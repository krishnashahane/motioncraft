<p align="center">
  <img src="assets/app-icon/motioncraft-1024.png" width="112" height="112" alt="MotionCraft icon: a coral play mark with motion trails on a dark tile">
</p>

<h1 align="center">MotionCraft</h1>

<p align="center">
  <b>A non-linear video editor written in Rust.</b><br>
  Edit, grade, mix and export on macOS, Windows, Linux and the web. No FFmpeg.
</p>

<p align="center">
  <a href="https://github.com/krishnashahane/motioncraft/actions/workflows/ci.yml"><img alt="CI" src="https://img.shields.io/github/actions/workflow/status/krishnashahane/motioncraft/ci.yml?branch=main&style=flat-square&label=CI"></a>
  <a href="#license"><img alt="License: MIT OR Apache-2.0" src="https://img.shields.io/badge/license-MIT%20%7C%20Apache--2.0-f0443a?style=flat-square"></a>
  <img alt="Status: alpha" src="https://img.shields.io/badge/status-alpha-ffb23e?style=flat-square">
</p>

<p align="center">
  <img src="docs/images/motioncraft-hero.png" alt="MotionCraft in the Color workspace: Effect Controls with keyframes, the Program monitor, the color grading panel, project bins and a multi-track timeline with loudness meters" width="100%">
</p>

## Highlights

- **Its own codecs.** H.264, HEVC, ProRes, VP8, VP9, AV1, AAC and Opus, written in Rust from the specifications and checked frame by frame against reference decoders.
- **Exact timing.** Edits use integer ticks, so 23.976, 29.97 drop-frame and 59.94 never drift.
- **GPU compositing in linear light** on Metal, Vulkan, DirectX 12 and WebGPU, with a CPU path tested to match it.
- **Scriptable.** All 650+ actions are typed commands, shared by the UI, the CLI, a JSON control channel and an MCP server.
- **Safe saves.** Atomic writes, rolling auto-save and a crash-recovery journal.

| | |
|---|---|
| **Edit** | Three-point editing, ripple, roll, slip, slide, razor, Trim Monitor, multicam, nesting, markers, full undo history |
| **Color** | Curves, color wheels, HSL secondaries, looks, waveform and vectorscope, 32-bit float throughout |
| **Effects** | 90+ effects, about 30 transitions, 26 blend modes, Bezier keyframes with graphs |
| **Audio** | EBU R128 loudness meters, EQ, dynamics, reverb, noise reduction, mixer with sends and automation |
| **Text** | Titles with bidi text and shape tools; SRT, WebVTT, SCC and CEA-608/708 captions |
| **Export** | H.264 MP4, ProRes, DNxHR, MXF, PNG sequence, GIF, WAV; hardware encoding where available |
| **Interchange** | FCP 7 XML, FCPXML, OpenTimelineIO, EDL, AAF, OMF |

<table>
  <tr>
    <td width="50%"><img src="docs/images/motioncraft-assembly.png" alt="Assembly workspace with bins, Source and Program monitors and a three-track timeline"></td>
    <td width="50%"><img src="docs/images/motioncraft-color.png" alt="Color workspace with waveform and vectorscope beside the Program monitor"></td>
  </tr>
  <tr>
    <td width="50%"><img src="docs/images/motioncraft-keyframes.png" alt="Effect Controls with value and velocity graphs of an eased Scale keyframe"></td>
    <td width="50%"><img src="docs/images/motioncraft-export.png" alt="Export mode with destinations, a preview frame and H.264 settings"></td>
  </tr>
</table>

## Quick start

Requires [Rust](https://rustup.rs) 1.95+. On Linux, also install `libasound2-dev` and `libgtk-3-dev`.

```sh
git clone https://github.com/krishnashahane/motioncraft.git
cd motioncraft
cargo run --release -p motioncraft -- --demo     # desktop app with a demo project
cargo xtask web --serve 8765                      # browser build at http://127.0.0.1:8765
cargo run --release -p motioncraft-cli -- mcp --headless   # MCP server for agents
```

The browser build needs the `wasm32-unknown-unknown` target and `wasm-bindgen-cli` ([setup](docs/web.md)).

## Docs

[Architecture](docs/architecture.md) · [Agents](docs/agents.md) · [Project files](docs/project-files.md) · [Keyboard](docs/keyboard.md) · [Web](docs/web.md) · [Testing](docs/testing.md)

## Status

Alpha. Editing, color, effects, captions, mixing and export work today. Not yet supported: `.prproj` import, VST3/AU/OpenFX plugins, and software HEVC/AV1 export. Bug reports with real footage are welcome: [open an issue](https://github.com/krishnashahane/motioncraft/issues).

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). Report vulnerabilities privately as described in [SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE), at your option. Third-party notices are in [NOTICE](NOTICE) and [ATTRIBUTION.md](ATTRIBUTION.md). Screenshots use public-domain footage.
