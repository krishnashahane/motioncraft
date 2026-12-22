<p align="center">
  <img src="assets/app-icon/motioncraft-1024.png" width="112" height="112" alt="MotionCraft icon: a coral play mark with motion trails on a dark tile">
</p>

<h1 align="center">MotionCraft</h1>

<p align="center">
  <b>A professional non-linear video editor, written in pure Rust.</b><br>
  Edit, grade, mix and deliver on macOS, Windows, Linux and the web, with no FFmpeg inside.
</p>

<p align="center">
  <a href="https://github.com/krishnashahane/motioncraft/actions/workflows/ci.yml"><img alt="CI" src="https://img.shields.io/github/actions/workflow/status/krishnashahane/motioncraft/ci.yml?branch=main&style=flat-square&label=CI"></a>
  <a href="#license"><img alt="License: MIT OR Apache-2.0" src="https://img.shields.io/badge/license-MIT%20%7C%20Apache--2.0-f0443a?style=flat-square"></a>
  <img alt="Written in Rust" src="https://img.shields.io/badge/pure-Rust-1d1f2c?style=flat-square&logo=rust&logoColor=white">
  <img alt="Runs on macOS, Windows, Linux and the web" src="https://img.shields.io/badge/runs%20on-macOS%20%7C%20Windows%20%7C%20Linux%20%7C%20Web-1d1f2c?style=flat-square">
  <img alt="Status: alpha" src="https://img.shields.io/badge/status-alpha-ffb23e?style=flat-square">
</p>

<p align="center">
  <img src="docs/images/motioncraft-hero.png" alt="MotionCraft in the Color workspace: Effect Controls with Scale and exposure keyframes, the Program monitor on a Saturn V launch with a lower third and a subtitle, the color grading panel, project bins and a multi-track timeline with loudness meters" width="100%">
</p>

<p align="center"><sub>A documentary cut from public-domain NASA footage, decoded, composited and graded entirely by MotionCraft's own code.</sub></p>

## Why MotionCraft

- **Familiar from the first minute.** Source and Program monitors, bins, a multi-track timeline, workspaces and the shortcuts your hands already know.
- **New from the bitstream up.** H.264, HEVC, ProRes, VP8, VP9, AV1, AAC and Opus are implemented in Rust from the public specifications and tested frame by frame against reference decoders.
- **Exact time.** Every edit runs on integer ticks (254,016,000,000 per second), so 23.976, 29.97 drop-frame and 59.94 never drift.
- **Linear-light GPU compositing.** A wgpu renderer (Metal, Vulkan, DirectX 12, WebGPU), with a CPU path that renders the same frames and is tested against it.
- **Built for agents.** All 650+ actions are commands with typed parameters. The UI, the CLI, a JSON control channel and an MCP server all dispatch the same commands.
- **Never lose work.** Atomic saves, rolling auto-save versions, and a crash-recovery journal written about a second after each edit.

## Features

| | |
|---|---|
| **Edit** | Three-point editing, insert/overwrite/lift/extract, ripple, roll, slip, slide, rate stretch and razor, Trim Monitor, multicam, nesting, markers, unlimited undo with History |
| **Color** | Basic Correction, Creative looks, RGB and hue curves, three-way color wheels, HSL Secondary and Vignette, plus waveform and vectorscope computed from the graded frame, all in 32-bit float |
| **Effects & motion** | 90+ video effects and about 30 transitions, 26 blend modes, Bezier keyframes with value and velocity graphs |
| **Audio** | BS.1770 / EBU R128 loudness meters, EQ, dynamics, limiter, reverb, DeNoise, track and clip mixers with sends, submixes and automation |
| **Titles & captions** | OpenType text engine with bidi, Type/Shape/Pen tools; SRT, WebVTT and SCC captions, CEA-608/708 and Teletext tracks, burn-in |
| **Export** | H.264/AAC MP4 with our own encoders, ProRes 422 HQ, DNxHR, MXF OP1a and OP-Atom, PNG sequences, GIF and WAV, as background jobs with cached render previews |
| **Interchange** | FCP 7 XML, FCPXML 1.9–1.11, OpenTimelineIO, CMX 3600 EDL, AAF and OMF |
| **Hardware** | Decoding through VideoToolbox, Media Foundation, VA-API and NVDEC, and hardware H.264/HEVC/AV1 encoding where the GPU offers it |

<table>
  <tr>
    <td width="50%"><img src="docs/images/motioncraft-assembly.png" alt="Assembly workspace: bins of thumbnails, Source and Program monitors and a three-track trailer timeline with a score and loudness meters"><br><sub><b>Assembly.</b> Cutting a trailer from public-domain films.</sub></td>
    <td width="50%"><img src="docs/images/motioncraft-color.png" alt="Color workspace with waveform and vectorscope beside the Program monitor"><br><sub><b>Color.</b> Live scopes beside the Program monitor.</sub></td>
  </tr>
  <tr>
    <td width="50%"><img src="docs/images/motioncraft-keyframes.png" alt="Effect Controls with value and velocity graphs of an eased Scale push-in"><br><sub><b>Motion.</b> An eased push-in with value and velocity graphs.</sub></td>
    <td width="50%"><img src="docs/images/motioncraft-export.png" alt="Export mode with destinations, a preview frame and H.264 settings"><br><sub><b>Export.</b> H.264 MP4 from our own encoder.</sub></td>
  </tr>
</table>

## Get started

You need [Rust](https://rustup.rs) 1.95 or newer.

```sh
git clone https://github.com/krishnashahane/motioncraft.git
cd motioncraft
cargo run --release -p motioncraft                          # the desktop app (add -- --demo for the demo project)
cargo run --release -p motioncraft-cli -- commands          # list every engine command
cargo run --release -p motioncraft-cli -- mcp --headless    # MCP server, no window
```

On Linux, install the ALSA (`libasound2-dev`) and GTK 3 (`libgtk-3-dev`) development packages first; see [docs/contributing.md](docs/contributing.md). New to editing here? Start with [video fades and audio keyframes](docs/getting-started-fades.md).

### Drive it from an agent

```jsonc
// JSON lines over the control channel, or the same commands as MCP tool calls
{"method": "engine.execute", "params": {"command": "timeline.place", "params": {"item": 1, "track": "V1", "seconds": 0}}}
{"method": "engine.execute", "params": {"command": "effects.apply", "params": {"effect": "Gaussian Blur"}}}
{"method": "ui.screenshot", "params": {"path": "frame.png"}}
```

Setup for MCP clients, the control channel and the CLI: [docs/agents.md](docs/agents.md).

## Documentation

| | |
|---|---|
| [Architecture](docs/architecture.md) | Layers, data model, time base, command system, render and export pipeline |
| [Agents](docs/agents.md) · [Control protocol](docs/control-protocol.md) | MCP, control channel and CLI reference |
| [Project files](docs/project-files.md) | Project format, migrations, auto-save and crash recovery |
| [Graphics](docs/graphics.md) · [Captions](docs/captions.md) · [Transcripts](docs/transcripts.md) | Text engine and graphic clips, caption tracks, speech to text |
| [Keyboard](docs/keyboard.md) · [Monitors](docs/monitors.md) · [Lined Script](docs/lined-script.md) | Shortcuts, monitor behavior, script-based editing |
| [Web](docs/web.md) · [Performance](docs/performance.md) · [Testing](docs/testing.md) | Browser build, benchmarks, test strategy |

## Status

MotionCraft is **alpha**. Editing, trimming, multicam, color, keyframes, effects, titles, captions, mixing, codecs and export work today. Still missing: native `.prproj` import, VST3/AU/OpenFX plugins, and software HEVC/AV1 export. Camera files from the wild get less testing than conformance streams. Bug reports with real footage help most: [open an issue](https://github.com/krishnashahane/motioncraft/issues).

## Contributing and security

Read [CONTRIBUTING.md](CONTRIBUTING.md) before opening a pull request. Report vulnerabilities privately as described in [SECURITY.md](SECURITY.md).

## License

Dual-licensed under [MIT](LICENSE-MIT) or [Apache-2.0](LICENSE-APACHE), at your option. Bundled fonts are SIL OFL 1.1. Third-party notices are in [NOTICE](NOTICE) and per-file provenance is in [ATTRIBUTION.md](ATTRIBUTION.md). Screenshots show public-domain footage and CC0 music.
