#!/usr/bin/env bash
# Exercise the manual deployment path without a GitHub account, API calls or a deployment.
set -euo pipefail
cd "$(dirname "$0")/.."
export GIT_DIR="$(git rev-parse --absolute-git-dir)"
tmp=$(mktemp -d)
trap 'rm -rf -- "$tmp"' EXIT
cp -R _readmes _data script "$tmp/"
cd "$tmp"
mkdir assets sources
cp _readmes/*.md sources/
cp _readmes/original/*.md sources/
export GITHUB_ACTIONS=true GITHUB_REPOSITORY=priyaranjankumar/priyaranjankumar.github.io
export GITHUB_EVENT_NAME=workflow_dispatch GITHUB_RUN_ID=1 GITHUB_OUTPUT="$tmp/output" GITHUB_ENV="$tmp/env"

gh() {
  local repo=${2#repos/priyaranjankumar/}
  if [[ $repo == */readme ]]; then
    local file="sources/${repo%/readme}.md"
    jq -n --rawfile md "$file" --arg sha "$(git hash-object "$file")" \
      '{type:"file",encoding:"base64",content:($md|@base64),sha:$sha}'
  elif [[ -e private ]]; then
    echo '{"visibility":"private"}'
  else
    jq -n --arg repo "$repo" '{visibility:"public",full_name:("priyaranjankumar/"+$repo)}'
  fi
}
curl() { cp live.json "${!#}"; }
export -f gh curl

check() {
  # Actions starts each run with a clean checkout.
  cp baseline/*.md _readmes/
  : > "$GITHUB_OUTPUT"
  bash script/sync-readmes --ci
  grep -Fxq "publish=$1" "$GITHUB_OUTPUT"
}

cp -R _readmes baseline
echo '{}' > live.json
check true
cp assets/readme-versions.json live.json
check false
printf '\n## Additional notes\n\nExample change.\n' >> sources/touchegg.conf.md
check true
grep -q 'Example change' _readmes/touchegg.conf.md
grep -q '| Gesture | Action |' _readmes/touchegg.conf.md
diff -qr --exclude=touchegg.conf.md baseline _readmes

# A failed publish doesn't update the live manifest. The next run must retry.
check true
cp assets/readme-versions.json live.json
check false
cp _readmes/original/touchegg.conf.md sources/touchegg.conf.md
check true
diff -qr baseline _readmes

# Each project publisher may read only the corresponding listed repository.
export GITHUB_REPOSITORY=priyaranjankumar/touchegg.conf
printf '\n## New gesture\n' >> sources/touchegg.conf.md
bash script/sync-readmes --project
grep -q 'New gesture' _readmes/touchegg.conf.md
grep -q '| Gesture | Action |' _readmes/touchegg.conf.md
jq -e '.readmes | keys == ["touchegg.conf"]' assets/readme-versions.json
if GITHUB_REPOSITORY=other/touchegg.conf bash script/sync-readmes --project; then exit 1; fi
if GITHUB_REPOSITORY=priyaranjankumar/unknown bash script/sync-readmes --project; then exit 1; fi
export GITHUB_REPOSITORY=priyaranjankumar/priyaranjankumar.github.io

# Refuse nonpublic sources, even when the token can read them.
touch private
if bash script/sync-readmes --ci; then exit 1; fi
echo "README synchronization tests passed."
