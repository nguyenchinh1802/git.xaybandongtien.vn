#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="/var/www/git.xaybandongtien.vn"

cd "$PROJECT_DIR"
git pull --ff-only origin main
chown -R www-data:www-data "$PROJECT_DIR/public"

echo "Deployment completed: https://git.xaybandongtien.vn"

