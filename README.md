# Sistem-Linux-Dasar

Dokumentasi teknis dan bukti praktik **LINUX-01 · Mengoperasikan Sistem Linux Dasar** dengan studi kasus penataan folder bersama lab komputer (`/srv/lab-bersama`) untuk jurusan **TKJ**, **DKV**, dan **Animasi** pada sesi `root` di mesin virtual (`SALMAtjkt2`), disusun mengikuti pola repositori bukti **LINUX-02** (`Pengelolaan-User-Akses-Linux`).

## Gambaran Umum & Situasi
Pada lab komputer sekolah terdapat satu direktori bersama `/srv/lab-bersama` yang awalnya menampung berkas campuran lintas jurusan—termasuk berkas dengan spasi dan tanda kurung seperti `'topologi-tkj-baru (3).pkt'`—tanpa pemisahan folder maupun pembatasan hak akses yang jelas. Kondisi tersebut berisiko menimbulkan salah pindah, tertimpa, atau terhapusnya berkas milik kelompok lain.

Praktik ini bertujuan:
- Memetakan isi direktori awal dan membuktikan lokasi kerja aktif melalui terminal
- Merapikan struktur berkas ke dalam folder `tkj`, `dkv`, `animasi`, dan `arsip-bersama`
- Menjalankan perintah diagnostik dasar sesuai kebutuhan kapasitas dan sesi
- Menetapkan kepemilikan akun jurusan (`siswa_tkj`, `siswa_dkv`, `siswa_animasi`), izin dasar (`755` pada direktori, `644` pada `BACA-SAYA.txt`), serta aturan penyimpanan
- Menguji pembatasan hak akses lintas akun (`Permission denied`) dan menjelaskan keluaran sistem baris demi baris

## Lingkungan Uji & Prasyarat
- **Sistem / Host:** Mesin virtual Linux (`SALMAtjkt2`) dengan partisi `/dev/sda1` (mount `/`, kapasitas `19G`, terpakai `7.7G`, tersedia `10G`, `44%`)
- **Shell & Hak Akses:** Bash; perekaman perintah dan tangkapan layar dilakukan pada sesi `root` (`uid=0(root)`), dengan pengujian lintas akun memakai `su - siswa_dkv`
- **Akun Uji:** `siswa_tkj`, `siswa_dkv`, dan `siswa_animasi`
- **Kebijakan Keamanan:** Tidak memuat data pribadi orang lain, kata sandi, kunci privat, token, maupun kredensial

## Struktur Direktori
```text
Sistem-Linux-Dasar/
├── README.md
├── dokumen/
│   ├── BACA-SAYA.txt
│   └── hasil-belajar.md
├── praktik/
│   ├── 01-navigasi-c1/
│   │   ├── README.md
│   │   └── bukti/
│   │       ├── .gitkeep
│   │       ├── 02-c1-navigasi_2.png
│   │       └── catatan-praktik.md
│   ├── 02-struktur-c2/
│   │   ├── README.md
│   │   └── bukti/
│   │       ├── .gitkeep
│   │       ├── 02-c2-struktur-1_2.png
│   │       ├── 02-c2-struktur-2_2.png
│   │       └── catatan-praktik.md
│   ├── 03-perintah-dasar-c3/
│   │   ├── README.md
│   │   └── bukti/
│   │       ├── .gitkeep
│   │       ├── 01-system-information_2.png
│   │       └── catatan-praktik.md
│   ├── 04-permission-c4/
│   │   ├── README.md
│   │   └── bukti/
│   │       ├── .gitkeep
│   │       ├── 03-file-management-permissions_2.png
│   │       └── catatan-praktik.md
│   └── 05-uji-lintas-akun-c5/
│       ├── README.md
│       └── bukti/
│           ├── .gitkeep
│           ├── 04-uji-lintas-akun-c5_2.png
│           └── catatan-praktik.md
└── skrip/
    ├──  setup-lab-bersama.sh
    ├── audit-permissions.sh
    ├── test-cross-account.sh
    ├── cleanup-simulasi.sh
    └── cek-linux-dasar.sh

```

## Peta Bukti Kemampuan (C1–C5)

| Kode | Kemampuan | Direktori Bukti | Artefak Tangkapan Layar | Ringkasan Verifikasi |
| --- | --- | --- | --- | --- |
| **C1** | Menavigasi direktori menggunakan terminal | `praktik/01-navigasi-c1/` | `bukti/02-c1-navigasi_2.png` | `pwd` di `/srv/lab-bersama/_kacau_awal` dan `ls -la` menampilkan 4 berkas awal |
| **C2** | Membuat, menyalin, memindahkan, dan menghapus file/direktori | `praktik/02-struktur-c2/` | `bukti/02-c2-struktur-1_2.png`, `bukti/02-c2-struktur-2_2.png` | Pemisahan ke `tkj`, `dkv`, `animasi`, `arsip-bersama`; `_kacau_awal` dihapus setelah diperiksa |
| **C3** | Menjalankan perintah Linux dasar sesuai kebutuhan | `praktik/03-perintah-dasar-c3/` | `bukti/01-system-information_2.png` | `id` (`uid=0(root)`), `df -h` (`10G` tersedia), dan `du -sh` (`4.0K` per folder) |
| **C4** | Membaca dan mengubah permission dasar | `praktik/04-permission-c4/` | `bukti/03-file-management-permissions_2.png` | Kepemilikan akun jurusan, mode `755` pada folder, dan `BACA-SAYA.txt` (`644`, `255` byte) |
| **C5** | Menjelaskan hasil perintah yang dijalankan | `praktik/05-uji-lintas-akun-c5/` | `bukti/04-uji-lintas-akun-c5_2.png` | `siswa_dkv` dapat membaca `BACA-SAYA.txt` & isi `tkj`, gagal menulis (`Permission denied`), serta `ls -ld` diuraikan |

## Cara Menjalankan & Memeriksa Ulang

1. **Audit kondisi sistem dan izin:**
```bash
bash skrip/cek-linux-dasar.sh

```


2. **Buka detail per tahap:** Baca `README.md` dan `bukti/catatan-praktik.md` di masing-masing subfolder `praktik/01-` hingga `05-`.
3. **Catatan konsistensi kepemilikan berkas:** Jika berkas di dalam folder jurusan masih tercatat milik `root`, selaraskan secara rekursif (`chown -R`) sesuai akun jurusan sebelum serah terima akhir.

## Aturan Kontribusi & Dokumentasi

* Simpan setiap tangkapan layar asli di `praktik/<modul>/bukti/` dengan nama yang dirujuk pada tabel indeks dan `catatan-praktik.md`
* Sertakan alasan keputusan teknis serta pembacaan keluaran yang sesuai dengan tangkapan layar, bukan sekadar salinan perintah
* Gunakan tag/commit Git yang jelas saat mengunci bukti agar rujukan pemeriksaan tidak bergantung pada perubahan *working tree*

## Penggunaan AI

AI digunakan untuk membantu menyusun struktur repositori, merapikan format tabel dan `README.md`, serta menyelaraskan draf penjelasan keluaran. Seluruh perintah diuji langsung di terminal (`SALMAtjkt2`) dan setiap angka, nama akun, tanggal, serta status `Permission denied` dicocokkan dengan tangkapan layar asli.

```

```
