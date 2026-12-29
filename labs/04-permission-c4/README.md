# 04 · Membaca dan Mengubah Permission Dasar (C4)

Dokumentasi bukti praktik **C4** untuk menyiapkan akun jurusan (`siswa_tkj`, `siswa_dkv`, `siswa_animasi`), memindahkan kepemilikan folder, menetapkan mode *permission* dasar (`755` dan `644`), serta membuat berkas aturan `BACA-SAYA.txt` pada sesi `root` di mesin virtual (`SALMAtjkt2`).

## Gambaran Umum & Tujuan
Praktik ini bertujuan menerapkan aturan akses agar pemilik folder dapat mengubah atau menghapus isi folder jurusannya sendiri, sementara jurusan lain hanya dapat membaca atau melihat daftar isinya tanpa mengubah data milik orang lain.

## Lingkungan Uji & Prasyarat
- **Host / Sistem:** Mesin virtual Linux (`SALMAtjkt2`)
- **Shell & Hak Akses:** Bash pada sesi `root` (`uid=0(root)`)
- **Akun yang Dibuat:** `siswa_tkj`, `siswa_dkv`, dan `siswa_animasi`

## Daftar Perintah
| Perintah | Fungsi dalam Kasus Ini |
| :--- | :--- |
| `useradd -m -s /bin/bash` | Membuat akun pengguna baru lengkap dengan *home directory* dan shell Bash. |
| `ls -ld` | Membaca mode *permission*, pemilik, grup, ukuran, dan waktu dari direktori/berkas itu sendiri. |
| `chown -R` | Mengubah pemilik dan grup folder jurusan beserta seluruh isinya secara rekursif. |
| `chmod 755` | Mengatur izin direktori menjadi `drwxr-xr-x` (pemilik: `rwx`; grup & lainnya: `r-x`). |
| `chmod 644` | Mengatur izin `BACA-SAYA.txt` menjadi `-rw-r--r--` (pemilik: `rw-`; grup & lainnya: `r--`). |

## Langkah Praktik
1. Buat tiga akun jurusan dan periksa kepemilikan awal:
   ```bash
   useradd -m -s /bin/bash siswa_tkj
   useradd -m -s /bin/bash siswa_dkv
   useradd -m -s /bin/bash siswa_animasi
   ls -ld /srv/lab-bersama /srv/lab-bersama/{tkj,dkv,animasi}
```


2. Tetapkan kepemilikan folder jurusan dan atur mode `755`:
   ```bash
   chown -R siswa_tkj:siswa_tkj /srv/lab-bersama/tkj
   chown -R siswa_dkv:siswa_dkv /srv/lab-bersama/dkv
   chown -R siswa_animasi:siswa_animasi /srv/lab-bersama/animasi
   chmod 755 /srv/lab-bersama /srv/lab-bersama/{tkj,dkv,animasi,arsip-bersama}

```


3. Buat `BACA-SAYA.txt`, atur mode `644`, lalu verifikasi ulang:
```bash
   cat << 'EOF' > /srv/lab-bersama/BACA-SAYA.txt
   ATURAN FOLDER BERSAMA LAB (TKJ, DKV, ANIMASI)
   1. Simpan file di folder jurusan masing-masing (tkj, dkv, animasi).
   2. Pemilik folder dapat mengubah/menghapus; jurusan lain hanya membaca.
   3. Jangan simpan data pribadi, kata sandi, kunci privat, atau token.
   EOF
   chmod 644 /srv/lab-bersama/BACA-SAYA.txt
   ls -ld /srv/lab-bersama /srv/lab-bersama/{tkj,dkv,animasi} /srv/lab-bersama/BACA-SAYA.txt

```



## Bukti Tangkapan Layar
![Bukti Kepemilikan, chmod, dan BACA-SAYA.txt C4](./bukti/03-file-management-permissions_2.png)
*Log teks pendamping tersedia di `./bukti/output.txt`.*

## Pembacaan Keluaran & Keputusan

* **Sebelum:** Seluruh folder (`/srv/lab-bersama`, `animasi`, `dkv`, `tkj`) dimiliki oleh `root:root`.
* **Sesudah:**
* `/srv/lab-bersama`: `drwxr-xr-x`, `root:root`, `4096`, `Dec 28 21:20`
* `/srv/lab-bersama/animasi`: `drwxr-xr-x`, `siswa_animasi:siswa_animasi`, `4096`, `Dec 28 21:17`
* `/srv/lab-bersama/dkv`: `drwxr-xr-x`, `siswa_dkv:siswa_dkv`, `4096`, `Dec 28 21:16`
* `/srv/lab-bersama/tkj`: `drwxr-xr-x`, `siswa_tkj:siswa_tkj`, `4096`, `Dec 28 21:16`
* `/srv/lab-bersama/BACA-SAYA.txt`: `-rw-r--r--`, `root:root`, `255`, `Dec 28 21:20`


* **Keputusan & Alasan:** Memilih mode `755` alih-alih `700` agar jurusan lain tetap bisa membaca isi folder sesuai aturan lab, serta mode `644` milik `root` pada `BACA-SAYA.txt` agar aturan terbaca semua pengguna tetapi tidak diubah oleh siswa.

## Penggunaan AI

AI membantu memvalidasi mode oktal `755`/`644` dan format tabel; seluruh keluaran `ls -ld` diverifikasi langsung dari tangkapan layar asli.

```

```
