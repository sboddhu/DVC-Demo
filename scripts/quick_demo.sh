#!/usr/bin/env bash
set -euo pipefail
pip -q install dvc
git init
dvc init
git add .
git commit -m "init" -q

dvc add data/raw/sample.csv
git add data/raw/sample.csv.dvc .gitignore
git commit -m "data v1" -q

echo "Pointer file (what Git stores):"
cat data/raw/sample.csv.dvc

echo "DVC cache (where data is stored):"
find .dvc/cache -maxdepth 2 | head -n 60
