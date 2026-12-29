#!/usr/bin/env bash
set -euo pipefail

BASE_DIR="/srv/lab-bersama"

for u in siswa_tkj siswa_dkv siswa_animasi; do
  id "$u" >/dev/null 2>&1 || useradd -m -s /bin/bash "$u"
done

mkdir -p "$BASE_DIR"/{tkj,dkv,animasi,arsip-bersama}

cat << 'EOF' > "$BASE_DIR/BACA-SAYA.txt"
ATURAN FOLDER BERSAMA LAB (TKJ, DKV, ANIMASI)
1. Simpan file di folder jurusan masing-masing (tkj, dkv, animasi).
2. Pemilik folder dapat mengubah/menghapus; jurusan lain hanya membaca.
3. Jangan simpan data pribadi, kata sandi, kunci privat, atau token.
EOF

chown -R siswa_tkj:siswa_tkj "$BASE_DIR/tkj"
chown -R siswa_dkv:siswa_dkv "$BASE_DIR/dkv"
chown -R siswa_animasi:siswa_animasi "$BASE_DIR/animasi"
chown -R root:root "$BASE_DIR/arsip-bersama"

chmod 755 "$BASE_DIR" "$BASE_DIR"/{tkj,dkv,animasi,arsip-bersama}
chmod 644 "$BASE_DIR/BACA-SAYA.txt"

echo "Setup selesai di $BASE_DIR"