=== KELUARAN TERMINAL ===
/srv/lab-bersama/_kacau_awal
total 8
drwxr-xr-x 2 root root 4096 Dec 28 21:13 .
drwxr-xr-x 3 root root 4096 Dec 28 21:12 ..
-rw-r--r-- 1 root root    0 Dec 28 21:13 catatan-rapat.txt
-rw-r--r-- 1 root root    0 Dec 28 21:13 poster-dkv-final2.png
-rw-r--r-- 1 root root    0 Dec 28 21:13 scene-animasi-rev.blend
-rw-r--r-- 1 root root    0 Dec 28 21:13 'topologi-tkj-baru (3).pkt'

=== CATATAN PEMAHAMAN ===
- `pwd` memastikan posisi kerja aktif sudah pindah ke `/srv/lab-bersama/_kacau_awal`.
- `ls -la` menampilkan entri `.` (folder saat ini) dan `..` (induknya), lalu 4 file awal milik `root:root` berukuran `0` byte.
- Nama `'topologi-tkj-baru (3).pkt'` memakai spasi dan tanda kurung, jadi saat dipindah di C2 perlu kutip atau pola wildcard yang aman.