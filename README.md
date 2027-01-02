<p align="center">
  <img src="assets/logo.png" alt="strata" width="200">
</p>

<p align="center">
  <b>Procedural 3D Shape Generator &amp; Software Renderer in Pure Blood</b>
</p>

<p align="center">
  <a href="https://github.com/KnightShadows/strata/actions/workflows/ci.yml"><img src="https://img.shields.io/github/actions/workflow/status/KnightShadows/strata/ci.yml?branch=main&label=CI&style=flat&colorA=111111&colorB=c41224" alt="CI"></a>
  <a href="https://github.com/KnightShadows/strata/actions/workflows/release.yml"><img src="https://img.shields.io/github/actions/workflow/status/KnightShadows/strata/release.yml?branch=main&label=Release&style=flat&colorA=111111&colorB=c41224" alt="Release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-Apache--2.0-c41224?style=flat&colorA=111111&colorB=c41224" alt="License: Apache-2.0"></a>
  <a href="https://blood-lang.org/"><img src="https://img.shields.io/badge/Blood-0.0.28%2B-c41224?style=flat&colorA=111111&colorB=c41224" alt="Blood 0.0.28+"></a>
  <a href="https://github.com/KnightShadows/strata/releases"><img src="https://img.shields.io/badge/Platforms-Linux%20%7C%20macOS%20%7C%20Windows-c41224?style=flat&colorA=111111&colorB=c41224" alt="Platforms: Linux | macOS | Windows"></a>
  <a href="https://github.com/KnightShadows/strata"><img src="https://visitor-badge.laobi.icu/badge?page_id=KnightShadows.strata&left_color=111111&right_color=c41224&left_text=Visitors" alt="Visitors"></a>
</p>

---

Pure [Blood](https://blood-lang.org/) port inspired by [`wrong-nebula/sculta`](https://github.com/wrong-nebula/sculta). Generates watertight OBJ / ASCII STL meshes, PBR `.mtl` libraries, and compressed PNG previews via a built-in Z-buffer renderer and Fixed-Huffman RLE DEFLATE encoder ([`src/render.blood`](src/render.blood)).

**Status (`0.1.6`):** Supports **220 parametric 3D objects** (with `#0`..`#999999` size/shape/material variants), a `box`, and a **235-object** 3D game city map. Mesh import, custom user profiles, and CSG booleans are not yet implemented.

## Install

```sh
# Linux / macOS
curl -fsSL https://raw.githubusercontent.com/KnightShadows/strata/main/scripts/install.sh | sh
```

```powershell
# Windows (PowerShell)
irm https://raw.githubusercontent.com/KnightShadows/strata/main/scripts/install.ps1 | iex
```

## Quick Start

```powershell
# Windows: ensure LLVM clang + ld.lld precede MSYS2 on PATH
$env:PATH = "C:\Program Files\LLVM\bin;" + $env:PATH

blood check
blood test
blood build --release -o strata.exe

# Use cmd /c on Windows (PowerShell 5.1 `>` writes UTF-16)
cmd /c "echo list                 | strata.exe"
cmd /c "echo wine_glass 64        | strata.exe > wine_glass.obj"
cmd /c "echo stl coffee_mug 64    | strata.exe > coffee_mug.stl"
cmd /c "echo render martini_glass | strata.exe > martini_glass.png"
cmd /c "echo render_city          | strata.exe > city.png"
cmd /c "echo units mm             | strata.exe"
cmd /c "echo revolve 48 0.3,0.0 0.4,0.5 0.25,0.9 | strata.exe > custom.obj"
cmd /c "echo cylinder 0.5 2 32    | strata.exe > cyl.obj"
cmd /c "echo yup torus 1 0.3 32   | strata.exe > torus_yup.obj"
cmd /c "echo inspect box_cad 2 3 4 | strata.exe"
```

Segment counts must be integers in `8..=512`. Invalid commands or out-of-range counts print an error and exit with status `1`.

> **Coordinate system:** `.obj` and `.stl` exports use **Z-up** (`z ∈ [0, height]`). In **Y-up** engines like Three.js, rotate `-Math.PI / 2` around X and shift `-box.min.y` to rest on `y = 0` (preserve native scale to keep relative proportions across objects).

## Catalog (220 Parametric Objects)

Defined in [`src/catalog.blood`](src/catalog.blood) across 8 categories: **drinkware** (40), **bottles** (35), **bowls & cookware** (30), **vases & planters** (25), **lamps & decor** (25), **mechanical / CAD** (25), **chess & toys** (20), and **kitchen tools & knobs** (20).

- Variant IDs `#0`..`#999999` combine the 220 base silhouettes with 4 materials, 10 height scales, 10 width scales, 10 belly ratios, and 10 wall thicknesses. Many IDs share geometry differing only by material.
- `profile_has_crossing` is unit-tested on all 220 base objects (0 crossings) and 500 sampled variants (0 crossings).

## 3D City Map

<p align="center">
  <img src="models/city_native.png" alt="strata 3D game city map" width="680">
</p>

3×3 block downtown map (`V=13973, F=21836`, `NM=0, B=0`) generated and rendered at `1200×800` by [`src/city.blood`](src/city.blood) in **`36.83 ms` median** (`34.70 ms` min, 5 runs): 32 buildings, 24 vehicles, 48 trees, 32 streetlights, 16 traffic signals, 36 bollards, 16 benches, 16 water towers, central park, roads, sidewalks, lane markings, and crosswalks.

Files: [`city.obj`](models/city.obj) (235 named `o <name>` objects) · [`city.mtl`](models/city.mtl) · [`city_native.png`](models/city_native.png) · [`models/objects/`](models/objects/)

## Model Gallery

| Cup (`glazed_porcelain`) | Vase (`matte_terracotta`) |
| :---: | :---: |
| ![cup](models/cup_native.png) | ![vase](models/vase_native.png) |
| [`cup.obj`](models/cup.obj) · [`cup.stl`](models/cup.stl) | [`vase.obj`](models/vase.obj) · [`vase.stl`](models/vase.stl) |

| Chess Pawn (`brushed_brass`) | Ceramic Bowl (`slate_stoneware`) |
| :---: | :---: |
| ![pawn](models/pawn_native.png) | ![bowl](models/bowl_native.png) |
| [`pawn.obj`](models/pawn.obj) · [`pawn.stl`](models/pawn.stl) | [`bowl.obj`](models/bowl.obj) · [`bowl.stl`](models/bowl.stl) |

## Benchmark (`strata` vs `sculta`)

Direct process benchmark (7 runs, no shell wrapper) on the earlier 25-building city (`V=8526, F=12960`) at ~960k pixels:

| Metric | **Strata** (`strata.exe`) | **Sculta** (`sculta.exe`) |
| --- | :---: | :---: |
| **Resolution** | `1200×800` (`960,000 px`) | `980×980` (`960,400 px`) |
| **Wall-clock (min / median)** | **`33.39 / 39.13 ms`** | `64.08 / 65.47 ms` |
| **Output PNG** | **`286,937 B`** | `334,223 B` |
| **Binary size** | **`306,688 B`** | `8,776,192 B` |

*Strata generates the city procedurally with 18-material shading; Sculta loads `city.obj` and renders a monochrome CAD iso preview with edges.*

## Layout

- `package.blood`, `src/` — Unified pure-Blood package (`math`, `units`, `cad`, `primitives`, `export`, `catalog`, `city`, `render`, `main`)
- `tests/` — End-to-end CLI smoke test suites (`smoke.ps1`, `smoke.sh`)
- `models/` — Generated `.obj`, `.stl`, `.mtl`, and `.png` showcase files (`models/objects/` holds 235 split city `.obj` files)
- `docs/PORTING.md` — Porting notes
- `.github/workflows/` — `ci.yml` and `release.yml`

## License

[`LICENSE`](LICENSE) (Apache-2.0, Copyright 2026 KnightShadows) · [`LICENSE-3RD-PARTY`](LICENSE-3RD-PARTY) (MIT, [`wrong-nebula/sculta`](https://github.com/wrong-nebula/sculta))
