#!/usr/bin/env bash
set -euo pipefail

REPOSITORY_DIR="/home/git.xaybandongtien.vn/repository"
WEB_DIR="/home/git.xaybandongtien.vn/public_html"

cd "$REPOSITORY_DIR"
git pull --ff-only origin main

mkdir -p "$WEB_DIR"
rsync -a --delete \
  --exclude=".well-known/" \
  "$REPOSITORY_DIR/public/" \
  "$WEB_DIR/"

echo "Deployment completed: https://git.xaybandongtien.vn"
