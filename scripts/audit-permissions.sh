#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="/srv/lab-bersama"

echo "=== Identitas & Kapasitas ==="
id
df -h "$BASE_DIR"
du -sh "$BASE_DIR"/*

echo ""
echo "=== Kepemilikan & Permission ==="
ls -ld "$BASE_DIR" "$BASE_DIR"/{tkj,dkv,animasi,arsip-bersama} "$BASE_DIR/BACA-SAYA.txt"
ls -la "$BASE_DIR"/{tkj,dkv,animasi,arsip-bersama}