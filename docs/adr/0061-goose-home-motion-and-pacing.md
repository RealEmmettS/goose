# 0061 — Goose Home, expressive motion and AppKit pacing

## Decision

Extend ADR 0052. Opening the application, including bare `goose`, launches the verified settings sibling with a start intent. The window reads the current runtime status first. A confirmed stopped state triggers the existing Rust start service once. An unknown state requires a refresh. A Finder reopen delivered to the active overlay requests Configure. Tray Configure and `goose settings` remain control-only. Login startup and typed start keep their existing routes.

Closing settings leaves the goose out. Stop and Quit both request graceful shutdown and wait for the existing acknowledgment. The window closes on a successful Quit. On Mac, the AppKit menu routes Save and Quit through the same message handlers. Close Settings goes through the window responder chain. Mac uses sidebar navigation, trailing switches and the system accent. High contrast retains the SDK's contrast theme and all platforms keep the embedded Makira faces.

## Configuration

The versioned Rust service renders a static PNG from the same rig and palette as the overlay. Draft colors never reach the live goose before Save. Built-ins change sound, hourly calls, movements and expressions. Named profiles save a bounded allowlist of personal preferences in the existing document under `[[profiles.saved]]`. A maximum of sixteen names, each up to 48 UTF-8 bytes, keeps the list and protocol bounded. No profile takes ownership of login startup, the desktop backend, safety, seasonal settings or reduced motion.

Switching uses the active file revision and the normal guarded save and conditional reload. Pending changes require an explicit discard. A single inline undo uses the revision after the switch. Further edits clear it. Profile management edits the document under the same lock. The renderer, runtime singleton, settings service, update and install ownership remain unchanged.

Mac navigation uses one searchable list with 32-point rows and 20-point AppKit symbol tiles. Bind switch state to the draft on every rebuild so that reloads, resets and profile changes replace retained pointer state. Keep the navigation and controls accessible through the SDK's AppKit provider.

An explicit `goose reset` or `goose setup --reset` replaces even a malformed settings file with fresh defaults. General requires confirmation and an unchanged revision. All routes use the same lock and save an exact, non-overwriting backup before replacement. Clear profiles and unknown keys only for this operation. Reconcile login startup for the default document and reload only a matching runtime. Never touch media, OS permission decisions or installer ownership.

## Motion and scheduling

Keep the projected anatomy, world-space foot contacts and interaction anchors. Weight transfers follow the lifted foot. A charge extends the neck and a call raises the bill and wings before settling. Reduce motion suppresses the secondary gestures. Start closer to the real exposed boundary while keeping the tallest initial pose hidden. Destination, seam and full exit checks are unchanged.

AppKit wakes for presentation deadlines and advances the fixed 120 Hz accumulator. Its overlay retains the ordinary sRGB-backed transparent window and bounded premultiplied bitmap. Each row copies active pixels and clears uncovered bytes, including padding. Reuse the button sample when checking foreign drag. Check trust and frontmost PID on each observation, and resolve expensive same-PID application identity at the AX worker cadence. Other backends coalesce only nearby presentation and simulation deadlines. Unix IPC blocks on the listener and a dedicated shutdown socket.

## Evidence boundary

`script/profile_macos.py` launches isolated workloads and records per-process counters. Optional frame sampling requires an explicit fresh output path and retains a bounded ring. Renderer timing excludes WindowServer. An engine export, a native settings capture, a cross-compile, a hosted native run and a physical acceptance session answer different questions. Record all overruns and obtain operator review before a release tag. Prior Windows performance and transparency investigations remain open.
