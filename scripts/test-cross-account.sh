#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="/srv/lab-bersama"
TEST_USER="${1:-siswa_dkv}"
TARGET_DIR="${2:-$BASE_DIR/tkj}"
PROBE_FILE="$TARGET_DIR/.uji-tulis-gagal.txt"

echo "=== Baca BACA-SAYA.txt sebagai $TEST_USER ==="
su - "$TEST_USER" -c "cat '$BASE_DIR/BACA-SAYA.txt'"

echo ""
echo "=== Lihat isi $TARGET_DIR sebagai $TEST_USER ==="
su - "$TEST_USER" -c "ls -la '$TARGET_DIR'"

echo ""
echo "=== Uji tulis (harus gagal: Permission denied) ==="
set +e
su - "$TEST_USER" -c "touch '$PROBE_FILE'"
RC=$?
set -e

echo "Exit code: $RC"
ls -ld "$TARGET_DIR"