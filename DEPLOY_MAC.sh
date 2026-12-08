#!/bin/bash
set -euo pipefail
# Run from the extracted package directory. Uses your own authenticated GitHub CLI.
cd "$(dirname "$0")"
command -v git >/dev/null || { echo 'Install Git first.'; exit 1; }
command -v gh >/dev/null || { echo 'Install GitHub CLI: brew install gh'; exit 1; }
gh auth status >/dev/null || { echo 'Run: gh auth login'; exit 1; }
repo='prashantyr/prashantrajguru.github.io'
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
printf 'Cloning %s...\n' "$repo"
gh repo clone "$repo" "$work/repo" -- --quiet
package_dir="$PWD"
cd "$work/repo"
branch="$(git branch --show-current)"
if [ "$branch" != 'main' ]; then echo "Expected main branch, found $branch. Stopping."; exit 1; fi
# Preserve the current public resume and other existing assets. Do not overwrite with private PDF.
for required in index.html case-studies.css case-studies/local-rag-workbench.html case-studies/prompt-security-gateway.html case-studies/llm-observability-lab.html; do
  test -f "$package_dir/$required" || { echo "Missing package file: $required"; exit 1; }
done
cp "$package_dir/index.html" ./index.html
cp "$package_dir/case-studies.css" ./case-studies.css
mkdir -p case-studies assets
cp "$package_dir"/case-studies/*.html case-studies/
cp "$package_dir"/assets/*.png assets/
cp "$package_dir"/assets/*.mp4 assets/
# Only remove known obsolete site generators when no page refers to them.
for stale in script.js app.js style.css styles.css projects.json; do
  if [ -f "$stale" ] && ! grep -Rq --fixed-strings "$stale" index.html case-studies/*.html; then
    git rm -f -- "$stale" 2>/dev/null || rm -f -- "$stale"
  fi
done
# Do not delete other repository files or existing resume PDFs.
git add index.html case-studies.css case-studies assets
if git diff --cached --quiet && git diff --quiet; then echo 'No changes to publish.'; exit 0; fi
printf '\nChanges to publish:\n'
git status --short
printf '\nPublishing to main...\n'
git commit -m 'Publish narrated AI project case studies and clean obsolete site assets'
git push origin main
printf '\nPublished. GitHub Pages URL: https://prashantyr.github.io/prashantrajguru.github.io/\n'
