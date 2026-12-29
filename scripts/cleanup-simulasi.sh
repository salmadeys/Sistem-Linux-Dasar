#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="/srv/lab-bersama"

rm -rf "$BASE_DIR/_kacau_awal"
find "$BASE_DIR" -name ".uji-tulis-gagal.txt" -delete 2>/dev/null || true

echo "Pembersihan simulasi selesai."
ls -la "$BASE_DIR"