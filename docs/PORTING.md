# strata — Porting & Verification Matrix

Pure Blood engine ported using `KnightShadows/BloodPort` v0.1.1 (`blood 0.0.25`, LLVM `clang 23.1.7`).
Upstream reference oracle: `wrong-nebula/sculta` (10 crates, 217 `.rs` files, 187,121 LOC).

## Complete Unit Matrix (30 / 30 `strata_*` units)

| Phase | Unit | Blood Effects | Gate |
| --- | --- | --- | --- |
| 1A | `strata_math` | `Pure` | **PASS** |
| 1A | `strata_units` | `Pure` | **PASS** |
| 1A | `strata_fasthash` | `Pure` | **PASS** |
| 1A | `strata_invariants` | `Pure` | **PASS** |
| 1B | `strata_selector` | `Pure` | **PASS** |
| 1B | `strata_boundary` | `Pure` | **PASS** |
| 1B | `strata_mesh` | `Pure` | **PASS** |
| 1B | `strata_edge_split` | `Pure` | **PASS** |
| 1B | `strata_scene` | `Pure` | **PASS** |
| 1C | `strata_primitives` | `Pure` | **PASS** |
| 1C | `strata_sketch2d` | `Pure` | **PASS** |
| 1C | `strata_deform` | `Pure` | **PASS** |
| 1C | `strata_ops` | `Pure` | **PASS** |
| 2 | `strata_boolean` | `Pure` | **PASS** |
| 2 | `strata_repair` | `Pure` | **PASS** |
| 2 | `strata_render` | `Pure` | **PASS** |
| 2 | `strata_codecs` | `Pure` | **PASS** |
| 2 | `strata_export` | `Pure` | **PASS** |
| 3 | `strata_lang_bare` | `Pure` | **PASS** |
| 3 | `strata_lang_compact` | `Pure` | **PASS** |
| 3 | `strata_lang_pipe` | `Pure` | **PASS** |
| 3 | `strata_lang_repair` | `Pure` | **PASS** |
| 4 | `strata_cli` | `std.sys.Host` | **PASS** |
| 4 | `strata_mcp` | `std.sys.Host` | **PASS** |
| 5 | `strata_sheet` | `Pure` | **PASS** |
| 5 | `strata_fem` | `Pure` | **PASS** |
| 5 | `strata_print` | `Pure` | **PASS** |
| 5 | `strata_cad` | `Pure` | **PASS** |
| 6 | `strata_server` | `std.sys.Host` | **PASS** |
| 6 | `strata_wasm` | `Pure` | **PASS** |
