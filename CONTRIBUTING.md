# Contributing to MotionCraft

Thanks for helping. The short version:

1. **Never crash.** No `unwrap()`, `expect()`, `panic!`, `unreachable!`, `todo!` or
   `unimplemented!` in production code, and no `unsafe` outside `crates/platform`. Return `Result`
   and treat every input as hostile.
2. **Clean room.** Don't copy another product's code, assets or wording, and don't read GPL, LGPL
   or AGPL source. Every asset needs an `.attribution` sidecar and a row in `ATTRIBUTION.md`.
3. **Every feature is a command.** Panels change engine state only through registered commands, so
   the CLI, the control channel and MCP can do everything the UI does.
4. **Run the checks** before you open a pull request:

   ```sh
   cargo fmt --all --check
   cargo clippy --workspace --all-targets -- -D warnings
   cargo test --workspace
   cargo xtask assets      # when you add or change an asset
   ```

Setup per OS, conventions, and how to add commands, effects, codecs and panels:
[docs/contributing.md](docs/contributing.md). Design: [docs/architecture.md](docs/architecture.md).
Tests: [docs/testing.md](docs/testing.md).

Contributions are licensed under MIT OR Apache-2.0, the project licence.
