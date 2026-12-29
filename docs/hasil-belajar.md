# Hasil Belajar · LINUX-01 (Mengoperasikan Sistem Linux Dasar)

Ringkasan capaian pembelajaran dan verifikasi teknis dari praktik penataan folder bersama lab komputer (`/srv/lab-bersama`) untuk jurusan **TKJ**, **DKV**, dan **Animasi** pada sesi `root` di mesin virtual (`SALMAtjkt2`), selaras dengan pola repositori **LINUX-02** (`Sistem-Linux-Dasar`).

## Ringkasan Capaian (C1–C5)
| Kode | Capaian | Bukti Utama | Hal yang Dipahami & Terverifikasi |
| :--- | :--- | :--- | :--- |
| **C1** | Navigasi direktori di terminal | `labs/01-navigasi-c1/bukti/02-c1-navigasi.png` | Memastikan posisi kerja dengan `pwd`, memetakan entri `.`/`..` dan berkas awal lewat `ls -la`, serta mengenali berkas berspasi/bertanda kurung (`'topologi-tkj-baru (3).pkt'`). |
| **C2** | Operasi file & direktori | `labs/02-struktur-c2/bukti/02-c2-struktur.png` | Memisahkan berkas ke `tkj`, `dkv`, `animasi`, dan `arsip-bersama`, menyalin catatan umum dengan `cp`, serta menghapus `_kacau_awal` lewat `rm -rf` setelah diperiksa. |
| **C3** | Perintah dasar & diagnostik | `labs/03-perintah-dasar-c3/bukti/01-system-information.png` | Membaca identitas sesi `uid=0(root)`, kapasitas `/dev/sda1` (`19G`, `7.7G` terpakai, `10G` tersedia, `44%`), dan ukuran awal tiap subfolder (`4.0K`). |
| **C4** | Permission dasar & aturan | `labs/04-permission-c4/bukti/03-file-management-permissions.png` | Membuat akun jurusan (`siswa_tkj`, `siswa_dkv`, `siswa_animasi`), mengatur kepemilikan folder, mode `755` (`drwxr-xr-x`), dan `BACA-SAYA.txt` mode `644` (`255` byte). |
| **C5** | Uji lintas akun & analisis keluaran | `labs/05-uji-lintas-akun-c5/bukti/04-uji-lintas-akun-c5.png` | Membuktikan `siswa_dkv` tetap bisa membaca `BACA-SAYA.txt` dan isi `tkj`, tetapi gagal menulis (`Permission denied`), serta menguraikan kolom `ls -ld`. |

## Pemahaman Inti
- **Keamanan sesi `root`:** Bekerja sebagai `root` menuntut pengecekan *path* sebelum `mv` atau `rm -rf` karena kesalahan kecil langsung berdampak pada sistem.
- **Keseimbangan baca vs. tulis:** Mode `755` pada direktori jurusan menjaga transparansi baca lintas jurusan sambil menahan hak tulis hanya pada pemilik; `BACA-SAYA.txt` di `644` milik `root` mencegah perubahan aturan oleh pengguna biasa.
- **Arah pengembangan lanjutan:** Bila kelak dibutuhkan kolaborasi tulis dalam satu tim proyek lintas jurusan, pendekatan yang lebih rapi adalah memakai grup bersama dengan bit `setgid` (`2775`), bukan membuka izin tulis ke `others`.

## Catatan Kebersihan & Penggunaan AI
- Tidak ada data pribadi orang lain, kata sandi, kunci privat, maupun token yang disimpan di repositori.
- AI membantu menyusun struktur tabel dan merapikan bahasa ringkasan; seluruh perintah dan angka diverifikasi langsung dari keluaran terminal (`SALMAtjkt2`).