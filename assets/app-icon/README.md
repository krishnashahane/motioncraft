# MotionCraft app icon

A rounded play mark with three motion trails, on a dark tile with a warm glow.

## Palette

| Colour | Hex | Used for |
|---|---|---|
| Tile | `#1d1f2c` → `#0a0b11` | vertical gradient behind the mark |
| Glow | `#ff5a3c` at 38 % | radial light behind the play mark |
| Mark | `#ff3d6e` → `#ffb23e` | the play mark and its trails |
| Nightly tile | `#221a42` → `#0d0a1d`, glow `#8a6bff` | the Nightly channel's field |

## Geometry

- A 512-unit viewBox tile, rounded square `rx=112`, full bleed, with a 3-unit top rim light.
- macOS renders (`motioncraft.icns`, `motioncraft-macos-512.png`) put the tile in Apple's grid (824 of
  1024 px, transparent margin). Windows, Linux and the web use the full-bleed tile.

## Files

| File | What |
|---|---|
| `motioncraft.svg` | canonical artwork |
| `motioncraft-small.svg` | copy of the artwork for the scalable Linux icon |
| `motioncraft-nightly.svg` | Nightly artwork (same mark, violet field) |
| `motioncraft-1024.png` | 1024 px render |
| `motioncraft-macos-512.png` | runtime Dock icon on macOS |
| `motioncraft.icns` | macOS bundle icon |
| `motioncraft.ico` | Windows icon, 16–256 px, embedded in `motioncraft.exe` by `apps/motioncraft/build.rs` |
| `hicolor/<size>/apps/app.motioncraft.editor.png`, `hicolor/scalable/…svg` | Linux icon theme |
| `motioncraft-nightly*.png`, `.ico`, `.icns` | the same set for the Nightly channel |

The web app's `apps/motioncraft-web/web/favicon.png` (128 px) comes from the same artwork.

## Regenerate

Run `packaging/icons.sh` (needs `resvg`; `iconutil` on macOS for the `.icns`; the `.ico` is packed by
`cargo xtask ico`). Every derived file needs its `.attribution` sidecar and a row in `ATTRIBUTION.md`.

Licence: [LICENSE.txt](LICENSE.txt) (MIT OR Apache-2.0).
