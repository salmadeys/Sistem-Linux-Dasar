# 05 · Uji Lintas Akun dan Menjelaskan Hasil Perintah (C5)

Dokumentasi bukti praktik **C5** untuk membuktikan pembatasan hak akses secara nyata dari akun non-pemilik (`siswa_dkv`) terhadap folder `tkj`, sekaligus menguraikan keluaran `ls -ld` baris demi baris pada sesi `root` di mesin virtual (`SALMAtjkt2`).

## Gambaran Umum & Tujuan
Pengaturan `chown` dan `chmod` belum lengkap tanpa pengujian langsung dari sudut pandang pengguna lain. Pengujian ini membuktikan bahwa akses baca (`BACA-SAYA.txt` dan daftar isi `tkj`) tetap berjalan, sedangkan upaya menulis berkas baru ditolak kernel (`Permission denied`).

## Lingkungan Uji & Prasyarat
- **Host / Sistem:** Mesin virtual Linux (`SALMAtjkt2`)
- **Shell & Hak Akses:** Pengujian dijalankan dari sesi `root` menggunakan `su - siswa_dkv -c "..."`
- **Target Uji:** `/srv/lab-bersama/BACA-SAYA.txt` dan `/srv/lab-bersama/tkj`

## Daftar Perintah
| Perintah | Fungsi dalam Kasus Ini |
| :--- | :--- |
| `su - siswa_dkv -c "..."` | Menjalankan perintah sebagai akun `siswa_dkv` tanpa login manual terpisah. |
| `cat /srv/lab-bersama/BACA-SAYA.txt` | Memastikan aturan penyimpanan dapat dibaca oleh akun non-`root`. |
| `ls -la /srv/lab-bersama/tkj` | Memastikan daftar isi folder `tkj` tetap terlihat oleh jurusan lain. |
| `touch /srv/lab-bersama/tkj/tes-dkv-gagal.txt` | Menguji penulisan file oleh non-pemilik (diharapkan gagal: `Permission denied`). |
| `ls -ld /srv/lab-bersama/tkj` | Menampilkan metadata *permission*, pemilik, grup, ukuran, dan waktu folder untuk diuraikan. |

## Langkah Praktik
1. Jalankan pengujian lintas akun dari `siswa_dkv` ke `tkj`:
   ```bash
   su - siswa_dkv -c "cat /srv/lab-bersama/BACA-SAYA.txt && ls -la /srv/lab-bersama/tkj && touch /srv/lab-bersama/tkj/tes-dkv-gagal.txt"

```


2. Tampilkan metadata folder `tkj` sebagai rujukan penjelasan:
   ```bash
   ls -ld /srv/lab-bersama/tkj

```



## Bukti Tangkapan Layar
![Bukti Uji Lintas Akun dan ls -ld C5](./bukti/04-uji-lintas-akun-c5_2.png)
*Log teks pendamping tersedia di `./bukti/output.txt`.*

## Pembacaan Keluaran & Keputusan

1. **`cat /srv/lab-bersama/BACA-SAYA.txt`:** Berhasil menampilkan seluruh 3 poin aturan lab karena mode `644` memberi izin baca (`r--`) bagi `others`.
2. **`ls -la /srv/lab-bersama/tkj`:** Berhasil menampilkan `.`, `..`, dan `'topologi-tkj-baru (3).pkt'` milik `siswa_tkj:siswa_tkj` (`0` byte, `Dec 28 21:13`).
3. **`touch /srv/lab-bersama/tkj/tes-dkv-gagal.txt`:** Menghasilkan `touch: cannot touch '/srv/lab-bersama/tkj/tes-dkv-gagal.txt': Permission denied`.
4. **Uraian baris `ls -ld /srv/lab-bersama/tkj`:**
* Keluaran: `drwxr-xr-x 2 siswa_tkj siswa_tkj 4096 Dec 28 21:16 /srv/lab-bersama/tkj`
* `d` → tipe entri adalah direktori.
* `rwx` → pemilik (`siswa_tkj`) bebas membaca (`r`), menulis/menghapus (`w`), dan masuk (`x`).
* `r-x` (tengah) → grup (`siswa_tkj`) hanya membaca dan masuk, tanpa izin tulis.
* `r-x` (akhir) → pengguna lain (`others`, termasuk `siswa_dkv`) hanya membaca dan masuk, sehingga perintah `touch` ditolak.
* `2` → jumlah *hard link*; `4096` → ukuran metadata direktori (byte); `Dec 28 21:16` → waktu modifikasi terakhir direktori.



* **Keputusan & Alasan:** Mempertahankan mode `755` karena sudah memenuhi syarat misi (pemilik dapat mengubah, jurusan lain hanya membaca). Jika kelak dibutuhkan kolaborasi tulis lintas jurusan, pendekatan yang lebih aman adalah membuat grup khusus dengan bit `setgid` (`2775`), bukan membuka izin tulis ke `others`.

## Penggunaan AI

AI membantu merapikan penjelasan kolom `ls -ld` baris demi baris; setiap angka, nama akun, tanggal, dan pesan galat dicocokkan langsung dengan tangkapan layar asli.

```

```
