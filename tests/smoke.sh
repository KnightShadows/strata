#!/usr/bin/env sh
# End-to-end smoke test suite for strata (Linux / macOS)
set -eu

BIN="${1:-./strata}"
if [ ! -x "$BIN" ]; then
  echo "Binary not found or not executable: $BIN" >&2
  exit 1
fi

TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

echo "version" | "$BIN" | grep -q "strata "
echo "count" | "$BIN" | grep -q "220 parametric objects"
echo "units mm" | "$BIN" | grep -q "unit=mm"

! echo "units parsec" | "$BIN" >/dev/null 2>&1
! echo "bogus_command" | "$BIN" >/dev/null 2>&1
! echo "revolve 16 0.2,0.0 0.5,1.0 0.5,0.0 0.2,1.0" | "$BIN" >/dev/null 2>&1

echo "wine_glass 24" | "$BIN" > "$TMPDIR/wine_glass.obj"
grep -q "^o wine_glass$" "$TMPDIR/wine_glass.obj"

echo "revolve 24 0.3,0.0 0.4,0.5 0.25,0.9" | "$BIN" > "$TMPDIR/custom.obj"
grep -q "^o strata_custom$" "$TMPDIR/custom.obj"

echo "inspect box_cad 2 3 4" | "$BIN" | grep -q "vol=24.0"
echo "cylinder 0.5 2 24" | "$BIN" > "$TMPDIR/cyl.obj"
echo "cone 0.6 0.2 1.5 24" | "$BIN" > "$TMPDIR/cone.obj"
echo "sphere 0.5 24" | "$BIN" > "$TMPDIR/sphere.obj"
echo "torus 1.0 0.3 24" | "$BIN" > "$TMPDIR/torus.obj"
echo "tube 0.6 0.4 1.2 24" | "$BIN" > "$TMPDIR/tube.obj"
echo "prism 6 0.5 0.4" | "$BIN" > "$TMPDIR/prism.obj"
echo "yup cylinder 0.5 2 16" | "$BIN" > "$TMPDIR/yup_cyl.obj"

echo "render_city" | "$BIN" > "$TMPDIR/city.png"
test -s "$TMPDIR/city.png"

echo "All smoke tests passed."
