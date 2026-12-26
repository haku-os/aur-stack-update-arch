#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PACKAGE_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"
PKGBUILD_PATH="$PACKAGE_DIR/PKGBUILD"

fail() { printf 'FAIL: %s\n' "$1" >&2; exit 1; }
pass() { printf 'PASS: %s\n' "$1"; }

tmp_dir="$(mktemp -d)"
trap 'rm -rf "$tmp_dir"' EXIT

[[ -f "$PKGBUILD_PATH" ]] || fail "falta PKGBUILD"
for dep in bash util-linux curl jq; do
  grep -Eq "['\"]${dep}['\"]" "$PKGBUILD_PATH" || fail "PKGBUILD no declara dependencia $dep"
done
pass "dependencias declaradas"

[[ -f "$PACKAGE_DIR/.SRCINFO" ]] || fail "falta .SRCINFO"
pass ".SRCINFO presente"

if command -v makepkg >/dev/null 2>&1; then
  cp -a "$PACKAGE_DIR/." "$tmp_dir/build"
  (
    cd "$tmp_dir/build"
    rm -rf src pkg ./*.pkg.tar.*
    makepkg --nodeps --noconfirm >/dev/null
  )
  shopt -s nullglob
  pkgs=("$tmp_dir/build"/rf-stack-update-*.pkg.tar.*)
  shopt -u nullglob
  [[ ${#pkgs[@]} -ge 1 ]] || fail "makepkg no produjo rf-stack-update-*.pkg.tar.*"
  tar_listing="$tmp_dir/tar.list"
  pkg_root="$tmp_dir/root"
  mkdir -p "$pkg_root"
  bsdtar -tvf "${pkgs[0]}" >"$tar_listing"
  bsdtar -xf "${pkgs[0]}" -C "$pkg_root"
  grep -q 'usr/bin/rf-stack-update' "$tar_listing" || fail "falta usr/bin/rf-stack-update"
  test -x "$pkg_root/usr/bin/rf-stack-update" || fail "usr/bin/rf-stack-update no es ejecutable"
  grep -q 'usr/lib/systemd/user/rf-stack-update.service' "$tar_listing" || fail "falta service"
  grep -q 'usr/lib/systemd/user/rf-stack-update.timer' "$tar_listing" || fail "falta timer"
  grep -q 'wants/' "$tar_listing" && fail "el paquete no debe incluir symlinks wants/"
  grep -q 'etc/skel/' "$tar_listing" && fail "el paquete no debe incluir etc/skel/"
  pass "paquete instala binario y unidades systemd --user sin wants/ ni etc/skel/"
  diff -u "$PACKAGE_DIR/.SRCINFO" <(cd "$PACKAGE_DIR" && makepkg --printsrcinfo) ||
    fail ".SRCINFO está desincronizado respecto a PKGBUILD"
  pass ".SRCINFO sincronizado con PKGBUILD"
else
  echo "SKIP: makepkg no está en este host; CI archlinux:latest cubre el empaquetado"
fi
