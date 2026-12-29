# 01 · Navigasi Direktori Menggunakan Terminal (C1)

Dokumentasi bukti praktik **C1** pada studi kasus penataan folder bersama lab komputer (`/srv/lab-bersama`) untuk jurusan **TKJ**, **DKV**, dan **Animasi** pada sesi `root` di mesin virtual (`SALMAtjkt2`).

## Gambaran Umum & Tujuan
Sebelum memindahkan atau mengubah hak akses berkas lintas jurusan, langkah awal yang wajib dilakukan adalah memastikan lokasi direktori kerja aktif dan memetakan seluruh isi folder penampungan awal (`_kacau_awal`). Langkah ini bertujuan mencegah salah pindah dan mengidentifikasi berkas yang memiliki spasi atau tanda kurung pada namanya.

## Lingkungan Uji & Prasyarat
- **Host / Sistem:** Mesin virtual Linux (`SALMAtjkt2`)
- **Shell & Hak Akses:** Bash pada sesi `root` (`uid=0(root)`)
- **Direktori Fokus:** `/srv/lab-bersama/_kacau_awal`
- **Kebijakan Keamanan:** Tidak memuat data pribadi orang lain, kata sandi, kunci privat, maupun token.

## Daftar Perintah
| Perintah | Fungsi dalam Kasus Ini |
| :--- | :--- |
| `mkdir -p` | Membuat direktori `_kacau_awal` beserta induknya (`/srv/lab-bersama`) bila belum ada. |
| `touch` | Membuat 4 berkas simulasi yang merepresentasikan kondisi bercampur lintas jurusan. |
| `cd` | Berpindah ke `/srv/lab-bersama/_kacau_awal`. |
| `pwd` | Membuktikan lokasi direktori kerja aktif saat ini. |
| `ls -la` | Menampilkan seluruh isi folder termasuk entri tersembunyi (`.` dan `..`), mode izin, pemilik, ukuran, dan waktu. |

## Langkah Praktik
1. Siapkan direktori simulasi dan berkas campuran lintas jurusan:
   ```bash
   mkdir -p /srv/lab-bersama/_kacau_awal
   touch /srv/lab-bersama/_kacau_awal/"topologi-tkj-baru (3).pkt" \
         /srv/lab-bersama/_kacau_awal/poster-dkv-final2.png \
         /srv/lab-bersama/_kacau_awal/scene-animasi-rev.blend \
         /srv/lab-bersama/_kacau_awal/catatan-rapat.txt
```


2. Pindah ke direktori target, lalu verifikasi lokasi dan isinya:
   ```bash
   cd /srv/lab-bersama/_kacau_awal && pwd && ls -la
```




## Bukti Tangkapan Layar
![Bukti Navigasi C1](./labs/01-navigasi-c1/bukti/02-c1-navigasi_2.png)
*Log teks pendamping tersedia di `./bukti/catatan-praktik.md`.*

## Pembacaan Keluaran & Keputusan

* **`pwd`:** Menampilkan `/srv/lab-bersama/_kacau_awal`, mengonfirmasi perpindahan direktori berhasil.
* **`ls -la`:** Menampilkan entri `.` (`drwxr-xr-x`, `4096`) dan `..` (`drwxr-xr-x`, `4096`) milik `root:root`, serta 4 berkas berukuran `0` byte (`Dec 28 21:13`): `catatan-rapat.txt`, `poster-dkv-final2.png`, `scene-animasi-rev.blend`, dan `'topologi-tkj-baru (3).pkt'`.
* **Keputusan & Alasan:** Membuat 4 folder tujuan terpisah pada tahap **C2** (`tkj`, `dkv`, `animasi`, `arsip-bersama`). Adanya spasi dan tanda kurung pada `'topologi-tkj-baru (3).pkt'` menjadi alasan penggunaan pola *wildcard* (`*tkj*`) saat pemindahan agar perintah `mv` tidak gagal.

## Penggunaan AI

AI digunakan untuk merapikan struktur dokumentasi dan format tabel; seluruh perintah dijalankan langsung di terminal (`SALMAtjkt2`) dan dicocokkan dengan tangkapan layar asli.

```

```
