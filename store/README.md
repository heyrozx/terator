# Aset Listing Google Play

Semua gambar untuk halaman toko Terator di Play Console (Pertumbuhan pengguna › Listingan toko).

| Folder | File | Ukuran | Tempat upload di Play Console |
|---|---|---|---|
| `app-icon/` | `app-icon-512.png` | 512 × 512 | Ikon aplikasi |
| `feature-graphic/` | `feature-graphic.png` | 1024 × 500 | Grafik fitur |
| `phone-screenshots/` | `01` … `08` | 1080 × 1920 (9:16) | Screenshot ponsel (upload sesuai urutan nomor) |

Urutan screenshot ponsel:

1. `01-buat-surat-resmi` — Beranda
2. `02-template-surat` — daftar template (diperbesar)
3. `03-isi-data-surat` — isi data surat + pilih Akun Surat
4. `04-edit-surat` — editor surat (diperbesar)
5. `05-kop-surat` — kop surat di pratinjau + pengaturan kop (ditandai Premium)
6. `06-akun-surat` — daftar Akun Surat (diperbesar)
7. `07-file-saya` — surat tersimpan
8. `08-preview-surat` — pratinjau surat (diperbesar)

Semua file PNG 24-bit tanpa alpha dan di bawah 8 MB, sesuai syarat Play Console.

## Membuat ulang

Screenshot asli aplikasi ada di `source/screens/` (390 × 844 pt, diambil 3× dari build web dengan data contoh; kop surat memakai instansi fiktif). Mockup ponsel (bingkai, kamera, tombol daya dan volume) digambar dengan CSS di `source/generate.js`; tiap mockup bisa diperbesar (`zoom`) dan boleh terpotong di tepi gambar. Ikon mahkota (`source/icons/`) berasal dari [Lucide](https://lucide.dev) (lisensi ISC). Font Roboto diambil dari `assets/fonts`, jadi tidak perlu internet.

```bash
# butuh Node.js + Playwright (Chromium)
node store/source/generate.js          # semua gambar
node store/source/generate.js 05       # hanya screenshot 05
node store/source/generate.js feature  # hanya grafik fitur
```
