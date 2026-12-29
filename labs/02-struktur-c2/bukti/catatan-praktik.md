=== KELUARAN TERMINAL (SEBELUM) ===
/srv/lab-bersama:
total 28
drwxr-xr-x 7 root root 4096 Dec 28 21:16 .
drwxr-xr-x 8 root root 4096 Dec 28 21:12 ..
drwxr-xr-x 2 root root 4096 Dec 28 21:16 animasi
drwxr-xr-x 2 root root 4096 Dec 28 21:16 arsip-bersama
drwxr-xr-x 2 root root 4096 Dec 28 21:16 dkv
drwxr-xr-x 2 root root 4096 Dec 28 21:13 _kacau_awal
drwxr-xr-x 2 root root 4096 Dec 28 21:16 tkj

/srv/lab-bersama/_kacau_awal:
total 8
-rw-r--r-- 1 root root 0 Dec 28 21:13 catatan-rapat.txt
-rw-r--r-- 1 root root 0 Dec 28 21:13 poster-dkv-final2.png
-rw-r--r-- 1 root root 0 Dec 28 21:13 scene-animasi-rev.blend
-rw-r--r-- 1 root root 0 Dec 28 21:13 'topologi-tkj-baru (3).pkt'

=== KELUARAN TERMINAL (SESUDAH rm -rf _kacau_awal) ===
/srv/lab-bersama:
total 24
drwxr-xr-x 6 root root 4096 Dec 28 21:17 .
drwxr-xr-x 8 root root 4096 Dec 28 21:12 ..
drwxr-xr-x 2 root root 4096 Dec 28 21:17 animasi
drwxr-xr-x 2 root root 4096 Dec 28 21:16 arsip-bersama
drwxr-xr-x 2 root root 4096 Dec 28 21:16 dkv
drwxr-xr-x 2 root root 4096 Dec 28 21:16 tkj

=== CATATAN PEMAHAMAN ===
- `cp` dipakai untuk `catatan-rapat.txt` ke `arsip-bersama/` karena dokumen umum perlu disalin, sedangkan file per jurusan dipindah dengan `mv`.
- Jumlah entri di `/srv/lab-bersama` turun dari 7 (termasuk `_kacau_awal`) menjadi 6 setelah `rm -rf` dijalankan.
- `rm -rf` wajib dicek path-nya dulu karena menghapus folder beserta isinya tanpa lewat tempat sampah.