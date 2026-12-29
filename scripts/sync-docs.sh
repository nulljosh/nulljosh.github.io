#!/bin/sh
# Rebuild docs/ from docs/ARCHITECTURE.md in every public repo and labs folder, so renamed, new and
# removed projects follow GitHub. Needs gh. The list comes from GitHub, never from the last run.
set -e
cd "$(dirname "$0")/.."
T=$(mktemp -d)
SKIP=" doorstock notes " # doorstock was folded into bcgd; notes is a private notebook

get() { # name, repo, path inside the repo
  code=$(curl -sS --retry 3 --max-time 30 -o "$T/$1.md" -w '%{http_code}' "https://raw.githubusercontent.com/nulljosh/$2/HEAD/$3")
  case $code in
    200) printf '\n<p class="src">Source: <a href="https://github.com/nulljosh/%s/blob/HEAD/%s">%s</a> in the %s repo.</p>\n' "$2" "$3" "$3" "$2" >> "$T/$1.md" ;;
    404) rm -f "$T/$1.md" ;;
    *) echo "$1: HTTP $code, nothing changed"; exit 1 ;;
  esac
}

repos=$(gh repo list nulljosh --limit 200 --visibility public --source --no-archived --json name -q '.[].name')
labs=$(gh api 'repos/nulljosh/labs/git/trees/HEAD?recursive=1' -q '.tree[].path | select(test("^[^/]+/docs/ARCHITECTURE[.]md$")) | split("/")[0]')
for r in $repos; do case "$SKIP" in *" $r "*) ;; *) get "$r" "$r" docs/ARCHITECTURE.md ;; esac; done
for n in $labs; do [ -f "$T/$n.md" ] || get "$n" labs "$n/docs/ARCHITECTURE.md"; done

[ "$(ls "$T" | wc -l)" -ge 20 ] || { echo "too few docs, nothing changed"; exit 1; }
rm -f docs/[a-z]*.md && cp "$T"/*.md docs/
printf '[%s]\n' "$(ls "$T" | LC_ALL=C sort | sed 's/\(.*\)\.md/"\1"/' | paste -sd, -)" > docs/index.json
echo "synced $(ls "$T" | wc -l | tr -d ' ') docs"
