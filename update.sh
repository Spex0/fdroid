#!/usr/bin/env bash
# Pull the latest release APK of each app, re-sign the index, publish to GitHub Pages.
set -euo pipefail
cd "$(dirname "$0")"
APPS=("Spex0/genug:Genug.apk:io.github.spex0.genug")

export JAVA_HOME="${JAVA_HOME:-$(ls -d "$HOME"/.local/share/mise/installs/java/temurin-21* | head -1)}"
export PATH="$JAVA_HOME/bin:$PATH" ANDROID_HOME="${ANDROID_HOME:-$HOME/Android/Sdk}"

for entry in "${APPS[@]}"; do
  IFS=: read -r gh_repo asset app_id <<<"$entry"
  tag=$(gh release view -R "$gh_repo" --json tagName --jq .tagName)
  tmp=$(mktemp -d)
  gh release download "$tag" -R "$gh_repo" -p "$asset" -D "$tmp"
  code=$("$ANDROID_HOME"/build-tools/35.0.0/aapt2 dump badging "$tmp/$asset" | sed -n "s/.*versionCode='\([0-9]*\)'.*/\1/p")
  dest="repo/${app_id}_${code}.apk"
  if [ ! -f "$dest" ]; then mv "$tmp/$asset" "$dest"; echo "Added $app_id $tag (versionCode $code)"; fi
  rm -rf "$tmp"
done

fdroid update 2>&1 | grep -E "WARNING|ERROR|Finished" || true
git add -A
git diff --cached --quiet && { echo "Nothing changed."; exit 0; }
git commit -q -m "Update repo index"
git push -q
echo "Published: https://spex0.github.io/fdroid/repo"
