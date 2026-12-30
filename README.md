<p align="center">
  <img src="assets/logo.png" alt="strata — 3D engine in pure Blood" width="320">
</p>

<p align="center">
  <b>Fast, Zero-Dependency Headless 3D Modeling &amp; CAD Engine in Pure Blood</b>
</p>

<p align="center">
  <a href="https://github.com/KnightShadows/strata/actions/workflows/release.yml"><img src="https://img.shields.io/github/actions/workflow/status/KnightShadows/strata/release.yml?branch=main&label=Release&style=flat&colorA=111111&colorB=c41224" alt="Release"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-Apache--2.0-c41224?style=flat&colorA=111111&colorB=c41224" alt="License: Apache-2.0"></a>
  <a href="https://blood-lang.org/"><img src="https://img.shields.io/badge/Blood-0.0.25%2B-c41224?style=flat&colorA=111111&colorB=c41224" alt="Blood 0.0.25+"></a>
  <a href="docs/PORTING.md"><img src="https://img.shields.io/badge/BloodPort-30%2F30%20Gated-c41224?style=flat&colorA=111111&colorB=c41224" alt="BloodPort 30/30 Gated"></a>
  <a href="https://github.com/KnightShadows/strata/releases"><img src="https://img.shields.io/badge/Platforms-Linux%20%7C%20macOS%20%7C%20Windows-c41224?style=flat&colorA=111111&colorB=c41224" alt="Platforms: Linux | macOS | Windows"></a>
</p>

This project is an updated version in pure Blood of [`wrong-nebula/sculta`](https://github.com/wrong-nebula/sculta).

A fast, zero-dependency headless 3D modeling & CAD engine written in pure [Blood](https://blood-lang.org/), ported and verified unit-by-unit with [KnightShadows/BloodPort](https://github.com/KnightShadows/BloodPort).

## Model Gallery (Smooth Curves + Analytical Normals + PBR `.mtl`)

Every model below is emitted by pure-Blood `strata.exe` using **Chaikin corner-cutting curve subdivision**, **analytical per-vertex normals (`vn`)**, **Newton-stabilized unit-circle revolution (`96` segments)**, and companion PBR materials ([`models/strata.mtl`](models/strata.mtl)). All verified **100% watertight & manifold (`WT=ok`, `NM=0`, `B=0`, `g=0`)**.

| Cup (`glazed_porcelain`) | Vase (`matte_terracotta`) |
| :---: | :---: |
| ![strata cup](models/cup.png) | ![strata vase](models/vase.png) |
| `V=4610 F=4704 WT=ok vol=0.158` · [`cup.obj`](models/cup.obj) · [`cup.stl`](models/cup.stl) | `V=6914 F=7008 WT=ok vol=0.148` · [`vase.obj`](models/vase.obj) · [`vase.stl`](models/vase.stl) |

| Chess Pawn (`brushed_brass`) | Ceramic Bowl (`slate_stoneware`) |
| :---: | :---: |
| ![strata pawn](models/pawn.png) | ![strata bowl](models/bowl.png) |
| `V=6146 F=6240 WT=ok vol=0.103` · [`pawn.obj`](models/pawn.obj) · [`pawn.stl`](models/pawn.stl) | `V=4994 F=5088 WT=ok vol=0.088` · [`bowl.obj`](models/bowl.obj) · [`bowl.stl`](models/bowl.stl) |

## Quick Start (Unified `strata` Package)

```powershell
# Windows: ensure LLVM clang + ld.lld precede MSYS2
$env:PATH = "C:\Program Files\LLVM\bin;" + $env:PATH

blood check
blood test
blood build -o strata.exe

# Export smooth PBR models + material library
"mtl"      | .\strata.exe > strata.mtl
"cup 96"   | .\strata.exe > cup.obj
"vase 96"  | .\strata.exe > vase.obj
"pawn 96"  | .\strata.exe > pawn.obj
"bowl 96"  | .\strata.exe > bowl.obj
"box"      | .\strata.exe > box.obj
"box_stl"  | .\strata.exe > box.stl
```

## Benchmark — Revolved 3D Cup (`48` segments, identical topology)

Measured on Windows with the exact same 12-ring hollow cup profile (`V=578`, `F=624`, `WT=ok`, `NM=0`, `B=0`, `g=0`, `vol=0.158`, `size=[0.88, 0.88, 0.915]`):

| Metric | Rust `sculta.exe` (full CLI) | Blood `strata.exe` / `strata_export.exe` |
| --- | ---: | ---: |
| Binary size | 8,776,192 B (~8.37 MB) | **197,120 B (~192 KB)** |
| OBJ-only wall time | 302.22 ms | **19.19 ms** |
| OBJ + PNG render wall time | 311.24 ms (`6.99 ms` kernel eval) | — *(rendering via oracle for now)* |
| Watertight / Manifold | `WT=ok`, `NM=0`, `B=0` | `WT=ok`, `NM=0`, `B=0` |
| Smooth high-poly (`cup 96` + `vn`) | — | `V=4610`, `F=4704`, `WT=ok`, `NM=0`, `B=0` |

> **Honest scope note:** `sculta.exe` includes the full Sculta-Pipe parser, CSG boolean kernel, software PBR renderer, and 20-format I/O stack. `strata.exe` currently unifies `strata.math`, `strata.primitives` (Chaikin subdivision + Newton-stabilized trig), and `strata.export` (smooth `vn` normals + PBR `.mtl` writer) with zero code duplication.

## Layout

- `package.blood` + `src/` — Unified pure-Blood `strata` package (`math.blood`, `primitives.blood`, `export.blood`, `main.blood`)
- `blood/strata_*` — 30 `BloodPort`-managed pure Blood units (`package.blood`, `src/port.blood`, `cases/cases.jsonl`, `REPORT.md`, `dist/SHA256SUMS`)
- `blood/audit.jsonl` — Append-only `BloodPort` audit trail
- `models/` — Generated watertight `.obj`, `.stl`, `.mtl`, and `.png` models (`cup`, `vase`, `pawn`, `bowl`)
- `docs/PORTING.md` — Complete 30-unit verification matrix

## License

See [`LICENSE`](LICENSE) for `strata` and [`LICENSE-3RD-PARTY`](LICENSE-3RD-PARTY) for the upstream MIT license of [`wrong-nebula/sculta`](https://github.com/wrong-nebula/sculta).
