# Terator design system

Terator dipakai pelajar, pencari kerja, perangkat desa dan kantor kecil yang
butuh surat resmi hari ini, di HP Android kelas menengah. Layar aplikasi adalah
layar kerja: cari template, isi data, ekspor PDF. Kejelasan lebih penting dari
dekorasi.

## Konsep

**Kertas di atas meja.** Kanvas kebiruan yang tenang, kartu putih tanpa garis
tepi, dan surat yang tampil sebagai lembar kertas. Warna utama adalah biru dari
goresan huruf T di logo Terator (`assets/img/terator_mark.png`).

Referensi pemisahan dan jarak: DESIGN.md Wise, Revolut dan Todoist
(getdesign.md / awesome-design-md). Kartu putih di atas kanvas berwarna,
pemisahan lewat kontras permukaan, state terpilih berupa tint, grid 4pt.

**Elemen yang diingat:** template surat tampil sebagai lembar kertas mini
(`PaperThumbnail`), bukan kotak ikon. Pengguna melihat "surat", bukan menu.

## Warna (`lib/core/styles.dart`)

| Token | Hex | Peran |
|---|---|---|
| `kPrimary` | `#3B3FE6` | Tombol utama, kartu hero Beranda, state aktif |
| `kPrimaryDark` | `#2A2DB8` | Teks di atas `kPrimarySoft` |
| `kPrimarySoft` | `#E7E8FD` | State terpilih, kotak ikon, tombol sekunder |
| `kViolet` | `#8B3DF5` | Ujung ungu logo; aksen kecil di dekat logo saja |
| `kInk` / `kTextPrimary` | `#161A2B` | Teks utama |
| `kTextSecondary` | `#4D5368` | Teks pendukung |
| `kTextMuted` | `#6B7085` | Keterangan, ikon non-aktif (AA 4.9:1 di putih) |
| `kBorder` | `#E9EAF3` | Hanya garis pemisah antar baris di dalam satu kartu |
| `kSurface` | `#EEF0F8` | Kanvas scaffold dan app bar ("meja") |
| `kSurfaceVariant` | `#E4E6F2` | Skeleton, track switch |
| `kCardWhite` | `#FFFFFF` | Kartu, app bar, "kertas" |
| `kPremium` | `#F2B200` | Lencana Premium (teks `kInk` di atasnya) |
| `kPremiumSoft` / `kPremiumText` | `#FFF5D6` / `#7A5200` | Latar dan teks info Premium |
| `kSuccess` / `kError` / `kWarning` | `#12805C` / `#C8322B` / `#9A5B00` | Status |

Satu-satunya gradien adalah logo itu sendiri. Permukaan lain warna solid.
Kategori surat tidak diberi warna berbeda: satu warna utama, ikon garis.

## Tipografi

Plus Jakarta Sans (huruf yang dirancang untuk identitas kota Jakarta) lewat
`google_fonts`. Skala: 26/700 judul layar besar, 20/700 judul, 16/700 judul
bagian, 14/400 isi, 13/600 label, 12/500 keterangan. Isi surat tetap memakai
huruf serif dari HTML template.

## Bentuk

- Radius: 6 untuk lembar kertas, 8 chip/lencana, 12 input/tombol, 16 kartu dan
  bottom sheet.
- Tanpa outline abu-abu. Kartu, input, chip dan baris adalah permukaan putih
  di atas kanvas `kSurface`. State terpilih memakai isian `kPrimarySoft`.
  Bayangan hanya untuk lembar kertas (`kShadowPaper`).
- Jarak (grid 4pt): tepi layar 16, antar item 8, judul bagian ke isi 8, antar
  bagian 20, padding baris 12 sampai 14.

## Komponen

- App bar sewarna kanvas tanpa garis bawah; Beranda menampilkan logo + "Terator".
- Navigasi bawah `NavigationBar` M3 putih dengan label lengkap.
- Satu tombol utama per layar (`AppTheme.primaryButton`), tombol sekunder
  berupa isian tint (`AppTheme.secondaryButton`).
- Ikon di baris daftar diletakkan di kotak 36x36 `kPrimarySoft`.
- Ikon: Lucide (`lucide_icons_flutter`) saja.
- Lencana Premium: `PremiumBadge`, kuning solid dengan teks gelap.
- State kosong: `EmptyState` (ikon, judul, satu kalimat, satu aksi).

## Mode gelap

Belum ada. Surat adalah kertas putih dan situs produk juga terang, jadi
aplikasi tetap terang. Ini keputusan yang dicatat, bukan lupa.

## Wireframe (HP 360)

```
┌────────────────────────────┐
│ [T] Terator        [Prem]  │  app bar kanvas
│ ┌ hero biru ─────── [kertas]┐
│ │ Mau buat surat apa?       │
│ │ [ Cari template...      ] │
│ └───────────────────────────┘
│ [4 surat dibuat][3 akun]   │
│ Kategori surat             │
│ (o)  (o)  (o)  (o)         │  grid 4 kolom
│ Sering dipakai             │
│ [kertas][kertas][kertas]   │  PaperThumbnail
├────────────────────────────┤
│ Beranda  File  Akun  Atur  │
└────────────────────────────┘
```
