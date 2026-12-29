=== KELUARAN TERMINAL ===
ATURAN FOLDER BERSAMA LAB (TKJ, DKV, ANIMASI)
1. Simpan file di folder jurusan masing-masing (tkj, dkv, animasi).
2. Pemilik folder dapat mengubah/menghapus; jurusan lain hanya membaca.
3. Jangan simpan data pribadi, kata sandi, kunci privat, atau token.
total 8
drwxr-xr-x 2 siswa_tkj siswa_tkj 4096 Dec 28 21:16 .
drwxr-xr-x 6 root      root      4096 Dec 28 21:20 ..
-rw-r--r-- 1 siswa_tkj siswa_tkj    0 Dec 28 21:13 'topologi-tkj-baru (3).pkt'
touch: cannot touch '/srv/lab-bersama/tkj/tes-dkv-gagal.txt': Permission denied
drwxr-xr-x 2 siswa_tkj siswa_tkj 4096 Dec 28 21:16 /srv/lab-bersama/tkj

=== CATATAN PEMAHAMAN ===
- `siswa_dkv` berhasil membaca `BACA-SAYA.txt` dan melihat isi `tkj` karena bit `r` dan `x` aktif untuk `others`.
- `touch` gagal dengan `Permission denied` karena `others` pada `/srv/lab-bersama/tkj` tidak punya izin tulis (`w`).
- Pada `ls -ld` (`drwxr-xr-x`), `d` = direktori, `rwx` = pemilik (`siswa_tkj`), `r-x` = grup, `r-x` = others.