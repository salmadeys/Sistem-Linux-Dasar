# 02 · Membuat, Menyalin, Memindahkan, dan Menghapus File/Direktori (C2)

Dokumentasi bukti praktik **C2** untuk merapikan berkas campuran dari `/srv/lab-bersama/_kacau_awal` ke dalam struktur folder per jurusan (**TKJ**, **DKV**, **Animasi**) serta satu folder arsip bersama (`arsip-bersama`) pada sesi `root` di mesin virtual (`SALMAtjkt2`).

## Gambaran Umum & Tujuan
Praktik ini bertujuan memisahkan berkas sesuai pemilik jurusannya, menyalin catatan umum agar dapat diakses tanpa mengganggu folder proyek, serta menghapus folder sementara `_kacau_awal` setelah seluruh berkas terverifikasi berpindah dengan aman.

## Lingkungan Uji & Prasyarat
- **Host / Sistem:** Mesin virtual Linux (`SALMAtjkt2`)
- **Shell & Hak Akses:** Bash pada sesi `root` (`uid=0(root)`)
- **Direktori Fokus:** `/srv/lab-bersama`
- **Kebijakan Keamanan:** Pemeriksaan sebelum dan sesudah dilakukan sebelum menjalankan `rm -rf`.

## Daftar Perintah
| Perintah | Fungsi dalam Kasus Ini |
| :--- | :--- |
| `mkdir -p` | Membuat folder tujuan (`tkj`, `dkv`, `animasi`, `arsip-bersama`) secara sekaligus. |
| `ls -la` | Memverifikasi kondisi direktori sebelum dan sesudah pemindahan/penghapusan. |
| `cp` | Menyalin `catatan-rapat.txt` ke `arsip-bersama/` sebagai salinan bersama. |
| `mv` | Memindahkan berkas tiap jurusan menggunakan pola nama (`*tkj*`, `*dkv*`, `*animasi*`). |
| `rm -rf` | Menghapus direktori sementara `_kacau_awal` setelah seluruh berkas utama dipindahkan. |

## Langkah Praktik
1. Buat folder tujuan dan periksa kondisi sebelum pemindahan:
```bash
   mkdir -p /srv/lab-bersama/{tkj,dkv,animasi,arsip-bersama}
   ls -la /srv/lab-bersama /srv/lab-bersama/_kacau_awal
```


2. Salin berkas umum dan pindahkan berkas per jurusan:
```bash
   cp /srv/lab-bersama/_kacau_awal/catatan-rapat.txt /srv/lab-bersama/arsip-bersama/
   mv /srv/lab-bersama/_kacau_awal/*tkj* /srv/lab-bersama/tkj/
   mv /srv/lab-bersama/_kacau_awal/*dkv* /srv/lab-bersama/dkv/
   mv /srv/lab-bersama/_kacau_awal/*animasi* /srv/lab-bersama/animasi/
```


3. Hapus folder sementara dan verifikasi kondisi akhir:
```bash
   rm -rf /srv/lab-bersama/_kacau_awal
   ls -la /srv/lab-bersama /srv/lab-bersama/tkj /srv/lab-bersama/dkv /srv/lab-bersama/animasi /srv/lab-bersama/arsip-bersama

```




## Bukti Tangkapan Layar
![Bukti Struktur C2 - Bagian 1](./bukti/02-c2-struktur-1_2.png)

![Bukti Struktur C2 - Bagian 2](./bukti/02-c2-struktur-2_2.png)

*Log teks pendamping tersedia di `./bukti/output.txt`.*

## Pembacaan Keluaran & Keputusan

* **Sebelum:** `/srv/lab-bersama` memuat 7 entri (termasuk `_kacau_awal` yang masih berisi 4 berkas awal).
* **Sesudah:** `_kacau_awal` telah terhapus (tersisa 6 entri di `/srv/lab-bersama`). Setiap berkas tercatat di folder tujuan yang tepat: `scene-animasi-rev.blend` di `animasi/`, `catatan-rapat.txt` di `arsip-bersama/`, `poster-dkv-final2.png` di `dkv/`, dan `'topologi-tkj-baru (3).pkt'` di `tkj/`.
* **Keputusan & Alasan:** Memakai `cp` untuk `catatan-rapat.txt` agar arsip bersama terpisah dari folder proyek jurusan, dan selalu memeriksa ulang daftar isi sebelum menjalankan `rm -rf` agar tidak ada berkas yang hilang.

## Penggunaan AI

AI digunakan untuk memverifikasi urutan perintah `cp`, `mv`, dan `rm -rf` yang aman serta merapikan format dokumentasi; seluruh eksekusi dilakukan langsung di terminal (`SALMAtjkt2`).

```

```
