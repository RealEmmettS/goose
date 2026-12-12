"""Profile an exact prebuilt Goose on macOS. No compilation, screenshots or global input."""
import argparse
import ctypes as C
import hashlib
import json
import os
from pathlib import Path
import platform
import statistics
import subprocess
import tempfile
import time

CONFIG = """goose_config_version = 2
[behavior]
can_attack_mouse=false
attack_randomly=false
first_wander_time_seconds=180.0
min_wandering_time_seconds=3600.0
max_wandering_time_seconds=3600.0
[safety]
no_mouse_steal=true
no_window_ride=true
pause_on_fullscreen=false
[mischief]
perch_and_ride=false
collect_windows=false
[audio]
enabled=false
[schedule]
seasonal=false
quiet_hours_enabled=false
"""


def usage(pid):
    # rusage_info_v4 has a 16-byte UUID followed by uint64_t counters.
    values = (C.c_uint64 * 64)()
    if C.CDLL(None).proc_pid_rusage(pid, 4, C.byref(values)):
        raise RuntimeError("No process resource sample")
    timebase = (C.c_uint32 * 2)()
    C.CDLL(None).mach_timebase_info(C.byref(timebase))
    return (time.monotonic(), (values[2] + values[3]) * timebase[0] / timebase[1] / 1e9,
            values[5], values[8] / 2**20, values[9] / 2**20, values[33])


def summarize(rows):
    cpu = [r["cpu"] for r in rows]
    rss = [r["rss_mib"] for r in rows]
    report = dict(cpu_median=statistics.median(cpu), cpu_mean=statistics.mean(cpu),
                  rss_max=max(rss), rss_growth=rss[-1] - rss[0],
                  wakeups_s=statistics.mean(r["wakes"] for r in rows),
                  billed_energy_delta=sum(r["energy"] for r in rows))
    if len(rows) >= 600:
        sizes = [r["footprint_mib"] for r in rows]
        report["last_5min_footprint_growth"] = (statistics.median(sizes[-300:])
                                               - statistics.median(sizes[-600:-300]))
    return report


def run(args, runtime):
    folder = args.out.resolve()
    folder.mkdir(parents=True, exist_ok=False)
    cfg = folder / "isolated.toml"
    cfg.write_text(CONFIG)
    settings = args.workload == "settings"
    exe = args.binary.resolve(strict=True)
    if settings:
        exe = exe.with_name("honk300-settings")
    env = dict(os.environ, XDG_RUNTIME_DIR=runtime)
    if args.frames:
        env["HONK300_MACOS_PROFILE"] = str(folder / "frames.json")
    cmd = [str(exe)] + ([] if settings else ["start"]) + ["--config", str(cfg)]
    record = dict(executable=str(exe), sha256=hashlib.sha256(exe.read_bytes()).hexdigest(),
                  arch=platform.machine(), os=platform.mac_ver()[0], workload=args.workload,
                  warmup=args.warmup, seconds=args.seconds, rows=[])
    def control(*argv):
        result = subprocess.run([str(exe), *argv], env=env, capture_output=True, text=True, timeout=35)
        return result.stdout + result.stderr
    with (folder / "process.log").open("w") as log:
        proc = subprocess.Popen(cmd, env=env, stdout=log, stderr=log)
        record["pid"] = proc.pid
        try:
            if settings:
                time.sleep(args.warmup)
            else:
                time.sleep(5)
                record["wander"] = control("do", "wander")
                if "accepted" not in record["wander"]:
                    raise RuntimeError(record["wander"])
                time.sleep(max(0, args.warmup-5))
            if proc.poll() is not None:
                raise RuntimeError("Startup failed, see process.log")
            if not settings:
                record["status"] = control("status")
                if "honk300: running" not in record["status"]:
                    raise RuntimeError(record["status"])
            if args.workload == "mud":
                record["requests"] = []
            last = usage(proc.pid)
            start = last[0]
            record["from_ms"] = time.time() * 1000
            for i in range(args.seconds):
                if args.workload == "mud" and i % 20 == 0:
                    record["requests"].append(control("do", "mud"))
                time.sleep(max(0, start + i + 1 - time.monotonic()))
                now = usage(proc.pid)
                dt = now[0] - last[0]
                record["rows"].append(dict(t=now[0]-start, cpu=100*(now[1]-last[1])/dt,
                                           wakes=(now[2]-last[2])/dt, rss_mib=now[3],
                                           footprint_mib=now[4], energy=now[5]-last[5]))
                last = now
            record["to_ms"] = time.time() * 1000
            record.update(summarize(record["rows"]))
            print({k:v for k,v in record.items() if k not in ("rows", "status")}, flush=True)
            if args.leaks:
                with (folder / "leaks.txt").open("w") as leaks:
                    record["leaks_status"] = subprocess.run(
                        ["leaks", str(proc.pid)], stdout=leaks, stderr=leaks, timeout=60).returncode
        finally:
            if proc.poll() is None:
                if not settings:
                    record["stop"] = control("stop")
                else:
                    proc.terminate()
                try:
                    proc.wait(timeout=35)
                except subprocess.TimeoutExpired:
                    proc.kill()
                    proc.wait()
                    record["forced_cleanup"] = True
            record["returncode"] = proc.returncode
            if args.frames and record.get("to_ms") and (folder/"frames.json").stat().st_size:
                data = json.loads((folder/"frames.json").read_text())
                frames = [f for f in data["samples"] if record["from_ms"] <= f["time_ms"] <= record["to_ms"]]
                def quantiles(seq):
                    values = sorted(seq)
                    return {f"p{q}": values[(len(values)*q+99)//100-1] for q in (50,95,99)}
                if len(frames)>1:
                    record["timing"] = dict(
                        count=len(frames), fps=len(frames)/args.seconds,
                        interval_ms=quantiles(b["time_ms"]-a["time_ms"] for a,b in zip(frames,frames[1:])),
                        paint_ms=quantiles((f["render_us"]+f["present_us"])/1000 for f in frames),
                        loop_ms=quantiles(f["loop_us"]/1000 for f in frames),
                        allocations=frames[-1]["allocations"]-frames[0]["allocations"])
            (folder / "sample.json").write_text(json.dumps(record, indent=2))
    if record.get("forced_cleanup") or (not settings and proc.returncode):
        raise RuntimeError("Unclean shutdown")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("binary", type=Path)
    parser.add_argument("out", type=Path)
    parser.add_argument("workload", choices=("walk", "mud", "settings"))
    parser.add_argument("--warmup", type=int, default=30)
    parser.add_argument("--seconds", type=int, default=120)
    parser.add_argument("--leaks", action="store_true")
    parser.add_argument("--frames", action="store_true")
    with tempfile.TemporaryDirectory(dir="/tmp", prefix="goose-") as directory:
        run(parser.parse_args(), directory)
