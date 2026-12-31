# strata — Porting Notes

`strata` is a pure [Blood](https://blood-lang.org/) procedural 3D shape generator and software renderer inspired by [`wrong-nebula/sculta`](https://github.com/wrong-nebula/sculta).

## Active Implementation (`src/`)

The unused `blood/strata_*` scaffold folders were removed. The active implementation lives in the unified root package (`package.blood`):

| Module | Purpose |
| --- | --- |
| `src/math.blood` | `Vec3`, range-reduced `sqrt_f64`, fast trig, unit-pair renormalization |
| `src/units.blood` | Length unit parsing & conversion (`um`, `mm`, `cm`, `m`, `in`, `ft`) |
| `src/cad.blood` | Parametric CAD solid kernel (`box_cad`, `cylinder`, `cone`, `sphere`, `torus`, `tube`, `prism`), transforms (`to_y_up`), volume/area inspection |
| `src/primitives.blood` | Box mesh, revolved profiles (`cup`, `vase`, `pawn`, `bowl`), Chaikin smoothing |
| `src/export.blood` | Watertight OBJ (analytical `vn` normals), ASCII STL, PBR `.mtl` |
| `src/catalog.blood` | 220 parametric objects with `#0`..`#999999` variants and `profile_has_crossing` check |
| `src/city.blood` | 3×3 downtown game city map (235 named `o <name>` objects) and fast rasterizer |
| `src/render.blood` | Z-buffer software renderer and single-pass Fixed-Huffman RLE DEFLATE PNG encoder |
| `src/main.blood` | CLI entrypoint (`list`, `count`, `obj`, `stl`, `render`, `revolve`, `units`, `city`, `render_city`, `version`, `help`) |

## Not Yet Implemented

- Mesh import / format conversion
- CSG booleans on triangle meshes
- MCP server and HTTP server
