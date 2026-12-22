//! Golden-image tests for MotionCraft's renderer (test-only crate; the library is empty).
//!
//! `tests/golden.rs` builds small procedural projects (no media files), renders one frame of each
//! through the CPU reference compositor (`motioncraft-render`) and compares it with a committed PNG
//! in `goldens/` using `motioncraft_testkit::golden`. The same scenes are composited on the GPU
//! (`motioncraft-gpu`) when an adapter is available and compared with the CPU result.
//!
//! Regenerate references with `MOTIONCRAFT_BLESS=1 cargo test -p motioncraft-golden`.
