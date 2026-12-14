#!/bin/sh
# Checks the website in site/ for the two properties a reviewer cannot be
# trusted to eyeball:
#   1. it loads nothing from any other host (no fonts, scripts, images,
#      stylesheets or trackers) -- the page argues for leaving no trail;
#   2. every download link names an asset the release pipeline publishes.
set -u
SITE=${1:-site}
fail=0

pages=$(find "$SITE" -name '*.html')
styles=$(find "$SITE" -name '*.css')
[ -n "$pages" ] || { echo "no HTML pages under $SITE"; exit 1; }

remote='(https?:)?//'

check() {
  hits=$(grep -nEi "$1" $2 2>/dev/null)
  if [ -n "$hits" ]; then
    echo "FAIL: $3"
    echo "$hits"
    fail=1
  fi
}

check "src=[\"']?$remote" "$pages" "a src attribute loads from another host"
check "<link[^>]*href=[\"']?$remote" "$pages" "a <link> loads from another host"
check "url\\([[:space:]]*[\"']?$remote" "$pages $styles" "a CSS url() loads from another host"
check "@import" "$pages $styles" "@import is not allowed"
check "srcset=|<iframe|<object|<embed|http-equiv" "$pages" "embedded or redirecting content is not allowed"

assets="deaddrop-windows-x64.zip deaddrop-macos-arm64.tar.gz deaddrop-linux-x64.tar.gz deaddrop-android.apk"
base='https://github.com/mangelsnc/dead-drop/releases/latest/download/'

for page in $pages; do
  for a in $assets; do
    for f in "$a" "$a.sha256"; do
      if ! grep -qF "href=\"$base$f\"" "$page"; then
        echo "FAIL: $page has no download link for $f"
        fail=1
      fi
    done
  done
  grep -oE "releases/latest/download/[^\"']+" "$page" | sed 's|.*/||' | sort -u | while read -r f; do
    known=0
    for a in $assets; do
      [ "$f" = "$a" ] || [ "$f" = "$a.sha256" ] && known=1
    done
    [ $known = 1 ] || { echo "FAIL: $page links an unknown asset: $f"; exit 1; }
  done || fail=1
done

[ $fail = 0 ] && echo "site check passed: $(echo $pages | wc -w | tr -d ' ') pages, no third-party loads, download links match the release assets"
exit $fail
