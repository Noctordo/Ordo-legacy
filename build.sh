#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
git clone --quiet --depth 1 --branch master https://github.com/SukkaLab/ruleset.skk.moe.git "$tmp/upstream"
src="$tmp/upstream"
rev=$(git -C "$src" rev-parse HEAD)
for file in index.html List/ip/china_ip.conf Clash/domainset/reject.txt sing-box/domainset/reject.json; do
  test -s "$src/$file" || { echo "Missing upstream file: $file" >&2; exit 1; }
done
# Publish static files only. Keep upstream notices and the original directory layout.
if [[ -n $(find "$src" Addon -type l -print -quit) ]]; then
  echo 'Unexpected symbolic link' >&2
  exit 1
fi
rm -rf "$src/.git" "$src/.github" "$src/CNAME" "$src/_worker.js" "$src/_redirects"
test ! -e "$src/Addon"
cp -R Addon "$src/Addon"
printf '%s\n' "$rev" > "$src/upstream.txt"
sed -i '0,/<body[^>]*>/s||&<nav>Ordo · <a href="/Addon/">Addon</a> · <a href="/upstream.txt">Upstream revision</a></nav>|' "$src/index.html"
rm -rf public
mv "$src" public
echo "Sukka $rev + Ordo Addon"
