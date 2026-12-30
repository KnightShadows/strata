# strata

This project is an updated version in pure Blood of [`wrong-nebula/sculta`](https://github.com/wrong-nebula/sculta).

A fast, zero-dependency headless 3D modeling & CAD engine written in pure [Blood](https://blood-lang.org/), ported and verified unit-by-unit with [KnightShadows/BloodPort](https://github.com/KnightShadows/BloodPort).

## Quick Start (Unified `strata` Package)

```powershell
# Windows: ensure LLVM clang + ld.lld precede MSYS2
$env:PATH = "C:\Program Files\LLVM\bin;" + $env:PATH

blood check
blood test
blood build -o strata.exe

# Run parameterized commands
"version"  | .\strata.exe
"box"      | .\strata.exe > box.obj
"box_stl"  | .\strata.exe > box.stl
"cup 128"  | .\strata.exe > cup_128.obj
```

## Benchmark — Revolved 3D Cup (`48` segments, identical topology)

Measured on Windows with the exact same 12-ring hollow cup profile (`V=578`, `F=624`, `WT=ok`, `NM=0`, `B=0`, `g=0`, `vol=0.158`, `size=[0.88, 0.88, 0.915]`):

| Metric | Rust `sculta.exe` (full CLI) | Blood `strata.exe` / `strata_export.exe` |
| --- | ---: | ---: |
| Binary size | 8,776,192 B (~8.37 MB) | **197,120 B (~192 KB)** |
| OBJ-only wall time | 302.22 ms | **19.19 ms** |
| OBJ + PNG render wall time | 311.24 ms (`6.99 ms` kernel eval) | — *(rendering via oracle for now)* |
| Watertight / Manifold | `WT=ok`, `NM=0`, `B=0` | `WT=ok`, `NM=0`, `B=0` |
| High-poly (`cup 128`) | `V=1538`, `F=1664`, `WT=ok` | `V=1538`, `F=1664`, `WT=ok`, `NM=0`, `B=0` |

> **Honest scope note:** `sculta.exe` includes the full Sculta-Pipe parser, CSG boolean kernel, software PBR renderer, and 20-format I/O stack. `strata.exe` currently unifies `strata.math` (range-reduced `[-π/2, π/2]` trig + sqrt-free Newton unit-circle re-normalization), `strata.primitives`, and `strata.export` with zero code duplication.

## Generated 3D Cup Preview

- Blood-generated OBJ (`48` segs): [`models/cup.obj`](models/cup.obj)
- Blood-generated OBJ (`128` segs, Newton-stabilized): [`models/cup_128.obj`](models/cup_128.obj)
- Watertight STL: [`models/cup.stl`](models/cup.stl)
- 2×2 quad-view render: [`models/cup.png`](models/cup.png)
- Rust oracle OBJ / render: [`models/cup_rust.obj`](models/cup_rust.obj), [`models/cup_rust.png`](models/cup_rust.png)

## Layout

- `package.blood` + `src/` — Unified pure-Blood `strata` package (`math.blood`, `primitives.blood`, `export.blood`, `main.blood`)
- `blood/strata_*` — 30 `BloodPort`-managed pure Blood units (`package.blood`, `src/port.blood`, `cases/cases.jsonl`, `REPORT.md`, `dist/SHA256SUMS`)
- `blood/audit.jsonl` — Append-only `BloodPort` audit trail
- `models/` — Generated watertight `.obj`, `.stl`, and `.png` models
- `docs/PORTING.md` — Complete 30-unit verification matrix
