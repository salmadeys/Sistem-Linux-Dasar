=== KELUARAN TERMINAL ===
uid=0(root) gid=0(root) groups=0(root)
Filesystem      Size  Used Avail Use% Mounted on
/dev/sda1        19G  7.7G   10G  44% /
4.0K    /srv/lab-bersama/animasi
4.0K    /srv/lab-bersama/arsip-bersama
4.0K    /srv/lab-bersama/dkv
4.0K    /srv/lab-bersama/tkj

=== CATATAN PEMAHAMAN ===
- `id` menunjukkan sesi berjalan sebagai `root` (`uid=0`), jadi punya akses penuh dan perlu ekstra hati-hati.
- `df -h` membaca kapasitas partisi `/dev/sda1` (`10G` masih kosong / `44%` terpakai), cukup untuk kebutuhan folder bersama awal.
- `du -sh` menunjukkan tiap subfolder baru memakan `4.0K` (ukuran blok/metadata awal).