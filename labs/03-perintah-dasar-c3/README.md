# 03 · Menjalankan Perintah Linux Dasar Sesuai Kebutuhan (C3)

Dokumentasi bukti praktik **C3** untuk memeriksa identitas sesi aktif, sisa kapasitas partisi penyimpanan, serta ukuran awal masing-masing folder jurusan di `/srv/lab-bersama` pada sesi `root` di mesin virtual (`SALMAtjkt2`).

## Gambaran Umum & Tujuan
Sebelum folder bersama dibuka untuk pemakaian lintas jurusan, administrator perlu memastikan hak akses sesi yang sedang aktif dan kecukupan ruang disk agar penyimpanan tidak penuh secara tiba-tiba.

## Lingkungan Uji & Prasyarat
- **Host / Sistem:** Mesin virtual Linux (`SALMAtjkt2`)
- **Shell & Hak Akses:** Bash pada sesi `root` (`uid=0(root)`)
- **Direktori Fokus:** `/srv/lab-bersama`

## Daftar Perintah
| Perintah | Fungsi dalam Kasus Ini |
| :--- | :--- |
| `id` | Menampilkan UID, GID, dan grup pengguna yang sedang aktif. |
| `df -h /srv/lab-bersama` | Menampilkan kapasitas total, ruang terpakai, dan sisa ruang disk pada partisi tempat `/srv/lab-bersama` berada. |
| `du -sh /srv/lab-bersama/*` | Menampilkan ringkasan ukuran masing-masing subfolder di dalam `/srv/lab-bersama`. |

## Langkah Praktik
Jalankan ketiga perintah diagnostik dalam satu rangkaian:
```bash
id && df -h /srv/lab-bersama && du -sh /srv/lab-bersama/*

```

## Bukti Tangkapan Layar
![Bukti Perintah Dasar dan Informasi Sistem C3](./bukti/01-system-information_2.png)
*Log teks pendamping tersedia di `./bukti/output.txt`.*

## Pembacaan Keluaran & Keputusan

* **`id`:** `uid=0(root) gid=0(root) groups=0(root)` — menegaskan sesi berjalan dengan hak administratif penuh.
* **`df -h /srv/lab-bersama`:** Partisi `/dev/sda1` (mount `/`) berukuran `19G`, terpakai `7.7G`, tersedia `10G` (`44%`).
* **`du -sh /srv/lab-bersama/*`:** Masing-masing subfolder (`animasi`, `arsip-bersama`, `dkv`, `tkj`) berukuran `4.0K`.
* **Keputusan & Alasan:** Dengan sisa ruang `10G` dan ukuran awal tiap subfolder `4.0K`, kapasitas dinyatakan aman untuk menampung file bersama jurusan tanpa perlu ekspansi partisi saat ini.

## Penggunaan AI

AI membantu memilih kombinasi perintah diagnostik yang relevan; pembacaan angka dan kesimpulan dicocokkan langsung dengan tangkapan layar asli.

```

```
