# Task #c4f

Imported from Completed

- [x] **M13 — dynamic moods + on-hour double honk** - platform-free mood machine, conservative default intensity, sleepy Z particles, mood-biased enabled tasks only, runtime-injected local time, honk tone mapping, config/TUI plumbing, ADR 0007, full local gate, and Windows smoke complete (done 2026-06-28) #c4f
  - [x] Added `honk-engine::mood` with deterministic weighted transitions and `MoodIntensity::{calm,normal,spicy}` mapping.
  - [x] Implemented mood effects as post-task modulation: sad/sleepy slow movement and lower posture, sleepy renders Z particles, hyper can request `HyperTask`, mischievous only duplicates already-enabled nab/collect factories.
  - [x] Added `World::set_local_time(LocalTime)` and on-hour double honk emission once per local hour.
  - [x] Added `HonkTone` to sound requests and mapped normal/high/low honks in the audio backend.
  - [x] Threaded Windows local-time sampling through the runtime without adding OS dependencies to `honk-engine`.
  - [x] Added ADR 0007 plus README/AGENTS/CLAUDE/changelog/task updates.
