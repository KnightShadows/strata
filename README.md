# strata

This project is an updated version in pure Blood of [`wrong-nebula/sculta`](https://github.com/wrong-nebula/sculta).

A fast, zero-dependency headless 3D modeling & CAD engine written in pure [Blood](https://blood-lang.org/), ported and verified unit-by-unit with [KnightShadows/BloodPort](https://github.com/KnightShadows/BloodPort).

## Benchmark — Revolved 3D Cup (`48` segments, identical topology)

Measured on Windows with the exact same 12-ring hollow cup profile (`V=578`, `F=624`, `WT=ok`, `NM=0`, `B=0`, `g=0`, `vol=0.158`, `size=[0.88, 0.88, 0.915]`):

| Metric | Rust `sculta.exe` (full CLI) | Blood `strata_export.exe` (export unit) |
| --- | ---: | ---: |
| Binary size | 8,776,192 B (~8.37 MB) | **199,680 B (~195 KB)** |
| OBJ-only wall time | 302.22 ms | **19.19 ms** |
| OBJ + PNG render wall time | 311.24 ms (`6.99 ms` kernel eval) | — *(rendering via oracle for now)* |
| Watertight / Manifold | `WT=ok`, `NM=0`, `B=0` | `WT=ok`, `NM=0`, `B=0` |
| Vertices / Faces | `578` / `624` | `578` / `624` |

> **Honest scope note:** `sculta.exe` includes the full Sculta-Pipe parser, CSG boolean kernel, software PBR renderer, and 20-format I/O stack. `strata_export.exe` is currently the focused pure-Blood exporter & zero-trig revolved cup unit (`blood/strata_export`). Both produce identical watertight topology (`V=578`, `F=624`, `g=0`, `vol=0.158`).

## Generated 3D Cup Preview

- Blood-generated OBJ: [`models/cup.obj`](models/cup.obj)
- Watertight STL: [`models/cup.stl`](models/cup.stl)
- 2×2 quad-view render: [`models/cup.png`](models/cup.png)
- Rust oracle OBJ / render: [`models/cup_rust.obj`](models/cup_rust.obj), [`models/cup_rust.png`](models/cup_rust.png)

## Environment Note (Windows)

On Windows with both MSYS2 and LLVM installed, prepend `C:\Program Files\LLVM\bin` to `PATH` so `blood build` / `blood run` uses LLVM `clang` + `ld.lld`:

```powershell
$env:PATH = "C:\Program Files\LLVM\bin;" + $env:PATH
```

## Layout

- `blood/strata_*` — 30 `BloodPort`-managed pure Blood units (`package.blood`, `src/port.blood`, `cases/cases.jsonl`, `REPORT.md`, `dist/SHA256SUMS`)
- `blood/audit.jsonl` — Append-only `BloodPort` audit trail
- `models/` — Generated watertight `.obj`, `.stl`, and `.png` models
- `docs/PORTING.md` — Complete 30-unit verification matrix
