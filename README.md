<p align="center">
  <img src="assets/logo.png" alt="strata — pure Blood 3D shape generator" width="200">
</p>

<p align="center">
  <b>Zero-Dependency Procedural 3D Shape Generator &amp; Software Renderer in Pure Blood</b>
</p>

<p align="center">
  <a href="https://github.com/KnightShadows/strata/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/KnightShadows/strata/ci.yml?branch=main&label=CI&style=flat&colorA=111111&colorB=c41224" alt="CI"></a>
  <a href="https://github.com/KnightShadows/strata/actions/workflows/release.yml"><img src="https://img.shields.io/github/actions/workflow/status/KnightShadows/strata/release.yml?branch=main&label=Release&style=flat&colorA=111111&colorB=c41224" alt="Release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-Apache--2.0-c41224?style=flat&colorA=111111&colorB=c41224" alt="License: Apache-2.0"></a>
  <a href="https://blood-lang.org/"><img src="https://img.shields.io/badge/Blood-0.0.28%2B-c41224?style=flat&colorA=111111&colorB=c41224" alt="Blood 0.0.28+"></a>
  <a href="https://github.com/KnightShadows/strata/releases"><img src="https://img.shields.io/badge/Platforms-Linux%20%7C%20macOS%20%7C%20Windows-c41224?style=flat&colorA=111111&colorB=c41224" alt="Platforms: Linux | macOS | Windows"></a>
</p>

---

This project is an updated version in pure Blood of [`wrong-nebula/sculta`](https://github.com/wrong-nebula/sculta).

**Current status (`0.1.1`):** `strata` currently generates four built-in smooth revolved shapes (`cup`, `vase`, `pawn`, `bowl`) plus a `box` directly from pure [Blood](https://blood-lang.org/) with zero external dependencies, exports watertight OBJ / ASCII STL / PBR `.mtl`, and renders 384×384 PNG previews using its own Z-buffer software renderer ([`src/render.blood`](src/render.blood)). Mesh import, custom user profiles, CSG booleans, and linking the standalone `blood/strata_*` contract units are not yet implemented.

## 3D Village Map (Generated &amp; Rendered Natively in Pure Blood)

<p align="center">
  <img src="models/village_native.png" alt="strata 3D village map" width="560">
</p>

A complete miniature village generated &amp; rendered in **126 ms** directly by `strata.exe` ([`src/village.blood`](src/village.blood)): terrain slab, cobblestone crossroads, central circular plaza, tiered water fountain, 4 cottages/townhomes with pitched roofs, chimneys, doors &amp; warm windows, 8 layered pine trees, and 4 streetlamps.
Files: [`village.obj`](models/village.obj) · [`village.mtl`](models/village.mtl) · [`village_native.png`](models/village_native.png)

## Model Gallery (Generated &amp; Rendered by `strata.exe`)

Every `.obj`, `.stl`, `.mtl`, and `_native.png` below is generated **directly by `strata.exe`** (seam-welded ASCII STL verified `WT=ok`, `NM=0`, `B=0`, `g=0` with `sculta.exe inspect`):

| Cup (`glazed_porcelain`) | Vase (`matte_terracotta`) |
| :---: | :---: |
| ![strata cup native render](models/cup_native.png) | ![strata vase native render](models/vase_native.png) |
| `V=4610 F=4704 WT=ok vol=0.158` · [`cup.obj`](models/cup.obj) · [`cup.stl`](models/cup.stl) | `V=6914 F=7008 WT=ok vol=0.148` · [`vase.obj`](models/vase.obj) · [`vase.stl`](models/vase.stl) |

| Chess Pawn (`brushed_brass`) | Ceramic Bowl (`slate_stoneware`) |
| :---: | :---: |
| ![strata pawn native render](models/pawn_native.png) | ![strata bowl native render](models/bowl_native.png) |
| `V=6146 F=6240 WT=ok vol=0.103` · [`pawn.obj`](models/pawn.obj) · [`pawn.stl`](models/pawn.stl) | `V=4994 F=5088 WT=ok vol=0.088` · [`bowl.obj`](models/bowl.obj) · [`bowl.stl`](models/bowl.stl) |

## Install

**Linux / macOS:**

```sh
curl -fsSL https://raw.githubusercontent.com/KnightShadows/strata/main/scripts/install.sh | sh
```

**Windows (PowerShell):**

```powershell
irm https://raw.githubusercontent.com/KnightShadows/strata/main/scripts/install.ps1 | iex
```

## Quick Start

```powershell
# Windows: ensure LLVM clang + ld.lld precede MSYS2
$env:PATH = "C:\Program Files\LLVM\bin;" + $env:PATH

blood check
blood test
blood build --release -o strata.exe

# Use cmd /c (avoid PowerShell 5.1 `>`, which writes UTF-16)
cmd /c "echo mtl         | strata.exe > strata.mtl"
cmd /c "echo cup 96      | strata.exe > cup.obj"
cmd /c "echo cup_stl 96  | strata.exe > cup.stl"
cmd /c "echo vase_stl 96 | strata.exe > vase.stl"
cmd /c "echo pawn_stl 96 | strata.exe > pawn.stl"
cmd /c "echo bowl_stl 96 | strata.exe > bowl.stl"
cmd /c "echo render_cup  | strata.exe > cup.png"
```

Valid segment counts for `cup`, `vase`, `pawn`, `bowl` (and `*_stl`) are integers in `8..=512`. Unknown commands, non-numeric segment counts, and out-of-range counts return an error message and exit with status `1`.

## Layout

- `package.blood` + `src/` — Unified pure-Blood `strata` package (`math.blood`, `primitives.blood`, `export.blood`, `render.blood`, `main.blood`)
- `models/` — Native `strata.exe`-generated `.obj`, `.stl` (`solid strata_*`), `.mtl`, and `.png` renders (`cup`, `vase`, `pawn`, `bowl`)
- `blood/strata_*` — 30 standalone `BloodPort` scaffolding/contract units (not yet linked into `src/`; currently use seed cases awaiting real oracle differential recording)
- `docs/PORTING.md` — Porting status matrix
- `.github/workflows/ci.yml` & `release.yml` — Push/PR verification and multi-platform release workflows

## License

See [`LICENSE`](LICENSE) for `strata` and [`LICENSE-3RD-PARTY`](LICENSE-3RD-PARTY) for the upstream MIT license of [`wrong-nebula/sculta`](https://github.com/wrong-nebula/sculta).
