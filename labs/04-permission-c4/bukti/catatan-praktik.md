=== KELUARAN TERMINAL ===
drwxr-xr-x 6 root           root           4096 Dec 28 21:20 /srv/lab-bersama
drwxr-xr-x 2 siswa_animasi  siswa_animasi  4096 Dec 28 21:17 /srv/lab-bersama/animasi
-rw-r--r-- 1 root           root            255 Dec 28 21:20 /srv/lab-bersama/BACA-SAYA.txt
drwxr-xr-x 2 siswa_dkv      siswa_dkv      4096 Dec 28 21:16 /srv/lab-bersama/dkv
drwxr-xr-x 2 siswa_tkj      siswa_tkj      4096 Dec 28 21:16 /srv/lab-bersama/tkj

=== CATATAN PEMAHAMAN ===
- `chown -R` memindahkan kepemilikan folder jurusan dari `root` ke akun masing-masing (`siswa_tkj`, `siswa_dkv`, `siswa_animasi`).
- Mode `755` (`drwxr-xr-x`) mengizinkan pemilik mengubah isi folder, sementara grup dan pengguna lain hanya bisa membaca/masuk.
- `BACA-SAYA.txt` memakai `644` (`-rw-r--r--`) milik `root` agar aturan bisa dibaca semua akun tapi tidak mudah diedit siswa.