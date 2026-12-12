//! Opt-in timings for real overlay presentations. No clocks/allocations on normal frames.
use serde::Serialize;
use std::collections::VecDeque;
use std::fs::{File, OpenOptions};
use std::time::{Instant, SystemTime, UNIX_EPOCH};

const CAPACITY: usize = 65536;
#[derive(Serialize)]
struct Sample {
    time_ms: f64,
    loop_us: f64,
    render_us: f64,
    present_us: f64,
    pixels: u64,
    allocations: usize,
}

pub(super) struct FrameProfile {
    file: File,
    start: Instant,
    epoch_ms: f64,
    samples: VecDeque<Sample>,
    frames: u64,
}

impl FrameProfile {
    pub(super) fn from_env() -> Option<Self> {
        let path = std::env::var_os("HONK300_MACOS_PROFILE")?;
        let file = OpenOptions::new()
            .write(true)
            .create_new(true)
            .open(path)
            .map_err(|err| eprintln!("Goose frame profile unavailable ({err})"))
            .ok()?;
        Some(Self {
            file,
            start: Instant::now(),
            epoch_ms: SystemTime::now()
                .duration_since(UNIX_EPOCH)
                .ok()?
                .as_secs_f64()
                * 1000.0,
            samples: VecDeque::new(),
            frames: 0,
        })
    }

    pub(super) fn record(
        &mut self,
        begin: Instant,
        render: Instant,
        present: Instant,
        pixels: u64,
        allocations: usize,
    ) {
        let end = Instant::now();
        self.frames += 1;
        if self.samples.len() == CAPACITY {
            self.samples.pop_front();
        }
        self.samples.push_back(Sample {
            time_ms: self.epoch_ms + (end - self.start).as_secs_f64() * 1000.0,
            loop_us: (render - begin).as_secs_f64() * 1e6,
            render_us: (present - render).as_secs_f64() * 1e6,
            present_us: (end - present).as_secs_f64() * 1e6,
            pixels,
            allocations,
        });
    }
}
impl Drop for FrameProfile {
    fn drop(&mut self) {
        #[derive(Serialize)]
        struct Report<'a> {
            pid: u32,
            frames: u64,
            samples: &'a VecDeque<Sample>,
        }
        let mut writer = std::io::BufWriter::new(&mut self.file);
        let report = Report {
            pid: std::process::id(),
            frames: self.frames,
            samples: &self.samples,
        };
        use std::io::Write;
        if let Err(e) = serde_json::to_writer(&mut writer, &report)
            .map_err(std::io::Error::other)
            .and_then(|_| writer.flush())
        {
            eprintln!("Goose frame profile failed ({e})");
        }
    }
}
