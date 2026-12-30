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

**Current status (`0.1.5`):** `strata` provides **220 parametric 3D objects** with **size, shape &amp; material variants (`#0`..`#999999`)** in [`src/catalog.blood`](src/catalog.blood), a `box`, and a **235-object** realistic 3D game `city` map directly from pure [Blood](https://blood-lang.org/) with zero external dependencies, exports watertight OBJ / ASCII STL / PBR `.mtl`, and renders compressed PNG previews using its own Z-buffer software renderer and single-pass Fixed-Huffman RLE DEFLATE encoder ([`src/render.blood`](src/render.blood)). Mesh import, custom user profiles, and CSG booleans are not yet implemented.

## 220 Parametric 3D Objects with Variants ([`src/catalog.blood`](src/catalog.blood))

- **220 named base objects** across 8 categories (cups, glasses, mugs, bottles, jars, vases, bowls, plates, cookware, chess pieces, lamps, candles, kitchen tools, knobs, funnels, nozzles, pipes, pulleys).
- **Parametric variants (`#0`..`#999999`):** deterministic combinations of the 220 base silhouettes with 4 PBR materials, 10 height scales, 10 width scales, 10 belly/curve ratios, and 10 wall thicknesses (note: many IDs share identical geometry differing only by material, so this is a variant address space over the 220 base objects rather than 1M distinct shapes).
- **Zero self-intersections:** `profile_has_crossing` enforces non-crossing `(r, z)` profiles with wall thickness clamped to `<= 0.42 * min(r)`, verified by unit tests across all **220/220** base objects and 500 sampled variants.

| Category | Count | Examples |
| --- | :---: | --- |
| **Cups, Glasses &amp; Drinkware** | **40** | `espresso_cup`, `coffee_mug`, `tumbler_glass`, `highball_glass`, `wine_glass`, `champagne_flute`, `martini_glass`, `beer_pint`, `goblet`, `chalice`, `trophy_cup` |
| **Bottles, Jars, Flasks &amp; Pitchers** | **35** | `wine_bottle`, `milk_bottle`, `water_bottle`, `olive_oil_bottle`, `perfume_bottle`, `erlenmeyer_flask`, `carafe`, `decanter`, `mason_jar`, `amphora`, `teapot_body` |
| **Vases &amp; Planters** | **25** | `vase_tall`, `vase_bud`, `vase_trumpet`, `vase_hourglass`, `terracotta_pot`, `bonsai_pot`, `hanging_pot`, `flower_urn` |
| **Bowls, Plates &amp; Cookware** | **30** | `soup_bowl`, `ramen_bowl`, `salad_bowl`, `mixing_bowl`, `dinner_plate`, `saucer`, `cake_stand`, `stock_pot`, `wok`, `skillet_pan`, `bucket` |
| **Chess, Toys &amp; Sports** | **20** | `chess_pawn`, `chess_rook`, `chess_bishop`, `chess_queen`, `chess_king`, `bowling_pin`, `spinning_top`, `yo_yo`, `dumbbell_end`, `weight_plate` |
| **Lamps, Candles &amp; Decor** | **25** | `candlestick`, `pillar_candle`, `hurricane_lamp`, `oil_lamp`, `lampshade_cone`, `bell_classic`, `column_doric`, `baluster`, `finial`, `pedestal` |
| **Kitchen Tools, Caps &amp; Knobs** | **20** | `pestle`, `rolling_pin`, `funnel_small`, `funnel_large`, `stopper_cork`, `door_knob`, `cabinet_knob`, `salt_shaker`, `pepper_mill` |
| **Mechanical, CAD &amp; Pipes** | **25** | `nozzle_cone`, `nozzle_venturi`, `pipe_flanged`, `pipe_reducer`, `washer_flat`, `flange_ring`, `pulley_v`, `spool_large`, `wheel_hub`, `traffic_cone` |

```powershell
cmd /c "echo list                 | strata.exe"
cmd /c "echo wine_glass 64        | strata.exe > wine_glass.obj"
cmd /c "echo stl coffee_mug 64    | strata.exe > coffee_mug.stl"
cmd /c "echo render martini_glass | strata.exe > martini_glass.png"
```

## 3D Game City Map (Generated &amp; Rendered Natively in Pure Blood)

<p align="center">
  <img src="models/city_native.png" alt="strata realistic 3D game city map" width="680">
</p>

A complete **3×3 block, 235 separate-object** modern downtown game map (`V=13973, F=21836`, `NM=0, B=0`) generated &amp; rendered natively at **`1200×800` in `36.83 ms` median** (`34.70 ms` min) by `strata.exe` ([`src/city.blood`](src/city.blood)): **32 buildings** (25 skyscrapers, helipad towers &amp; mid-rises + 7 street kiosks), **24 vehicles**, **48 trees**, **32 streetlights**, **16 traffic signals**, **36 safety bollards**, **16 park/plaza benches**, **16 rooftop water towers**, **central park fountain &amp; plaza**, plus roads, sidewalks, lane markings &amp; crosswalks — exported both as 235 named `o <name>` objects inside [`city.obj`](models/city.obj) and as **235 standalone files** under [`models/objects/`](models/objects/).
Files: [`city.obj`](models/city.obj) · [`models/objects/`](models/objects/) (`235` `.obj` files) · [`city.mtl`](models/city.mtl) · [`city_native.png`](models/city_native.png) (`305 KB`)

## Benchmark (`strata` vs `sculta`)

Direct process benchmark (7 runs, `ProcessStartInfo`, no shell wrapper) on the exact same 25-building city (`V=8526, F=12960`) at matching ~960k pixel counts:

| Metric | **Strata** (`strata.exe`, pure Blood) | **Sculta** (`sculta.exe`, Rust) | Comparison |
| --- | :---: | :---: | :---: |
| **Resolution** | `1200×800` (`960,000 px`) | `980×980` (`960,400 px`) | Matched (~0.04%) |
| **Wall-clock (min)** | **`33.39 ms`** | `64.08 ms` | **Strata `1.92×` faster** |
| **Wall-clock (median)** | **`39.13 ms`** | `65.47 ms` | **Strata `1.67×` faster** |
| **Output PNG size** | **`286,937 B`** (`280 KB`) | `334,223 B` (`326 KB`) | **Strata `1.16×` smaller** |
| **Binary size** | **`306,688 B`** (`299 KB`) | `8,776,192 B` (`8.37 MB`) | **Strata `28.6×` smaller** |

*Strata generates the city procedurally and renders 18-material shading with AO, glass sheen, and sky gradient; Sculta loads `models/city.obj` and renders a monochrome CAD isometric preview with edges.*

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
cmd /c "echo city        | strata.exe > city.obj"
cmd /c "echo city_mtl    | strata.exe > city.mtl"
cmd /c "echo render_city | strata.exe > city.png"
```

Valid segment counts for `cup`, `vase`, `pawn`, `bowl` (and `*_stl`) are integers in `8..=512`. Unknown commands, non-numeric segment counts, and out-of-range counts return an error message and exit with status `1`.

## Layout

- `package.blood` + `src/` — Unified pure-Blood `strata` package (`math.blood`, `primitives.blood`, `export.blood`, `catalog.blood`, `city.blood`, `render.blood`, `main.blood`)
- `models/` — Native `strata.exe`-generated `.obj`, `.stl` (`solid strata_*`), `.mtl`, and compressed `.png` renders (`city`, `cup`, `vase`, `pawn`, `bowl`), plus `models/objects/` (**235** separate city `.obj` files)
- `blood/strata_*` — 30 standalone `BloodPort` scaffolding/contract units (not yet linked into `src/`; currently use seed cases awaiting real oracle differential recording)
- `docs/PORTING.md` — Porting status matrix
- `.github/workflows/ci.yml` & `release.yml` — Push/PR verification and multi-platform release workflows

## License

See [`LICENSE`](LICENSE) for `strata` and [`LICENSE-3RD-PARTY`](LICENSE-3RD-PARTY) for the upstream MIT license of [`wrong-nebula/sculta`](https://github.com/wrong-nebula/sculta).
