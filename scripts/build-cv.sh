#!/usr/bin/env bash
# Build the LaTeX CV in cv/ and publish it as static/uploads/resume.pdf.
#
# cv/ is a separate private repo (git-ignored here). Only the compiled PDF
# is copied into the site, so check it before committing: whatever cv.tex
# shows (e.g. phone number) becomes public on the website.
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
cv_dir="$root/cv"
out="$root/static/uploads/resume.pdf"

if [[ ! -f "$cv_dir/cv.tex" ]]; then
  echo "error: $cv_dir/cv.tex not found" >&2
  exit 1
fi

cd "$cv_dir"
latexmk -xelatex -interaction=nonstopmode -halt-on-error cv.tex
cp cv.pdf "$out"
echo "Updated ${out#"$root"/}"
