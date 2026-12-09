# Terator design system

Terator dipakai pelajar, pencari kerja, perangkat desa dan kantor kecil yang
butuh surat resmi hari ini, di HP Android kelas menengah. Layar aplikasi adalah
layar kerja: cari template, isi data, ekspor PDF. Kejelasan lebih penting dari
dekorasi.

## Konsep: kertas dan tinta

Aplikasi ini membuat surat resmi, jadi tampilannya meminjam bahasa kertas:
kanvas putih, teks tinta, judul serif seperti kop dan isi surat. Semua warna
diturunkan dari logo: kanvas dan tinta diberi rona biru logo, dan biru huruf T
(`kPrimary`) adalah satu-satunya warna kuat (tombol utama, ikon baris, tab
aktif, chip terpilih).

Referensi (dipilih dari screenshot App Store): Bear, Notion dan Craft. Yang
diambil: judul besar serif di atas halaman, daftar polos dengan garis rambut,
satu warna brand, kertas putih sebagai satu-satunya "kartu".

**Elemen yang diingat:** template dan surat tampil sebagai lembar kertas
(`PaperThumbnail`) yang tergeletak di atas meja, bukan kotak ikon.

## Warna (`lib/core/styles.dart`)

| Token | Hex | Peran |
|---|---|---|
| `kSurface` | `#F8F8FC` | Kanvas semua layar, app bar, sheet, dialog |
| `kSurfaceVariant` | `#EEEFF8` | Isian "cekung": pencarian, input, chip, blok pengelompok, tombol sekunder |
| `kCardWhite` | `#FFFFFF` | Hanya kertas: pratinjau surat, `PaperThumbnail` |
| `kBorder` | `#E4E5F0` | Garis rambut antar baris dan di atas bar bawah. Bukan untuk membingkai kotak |
| `kInk` | `#161A2B` | Teks utama (navy, rona biru logo) |
| `kTextSecondary` | `#4A5068` | Paragraf |
| `kTextMuted` | `#646A80` | Keterangan (AA 4.5:1 di semua permukaan) |
| `kPrimary` | `#3B3FE6` | Biru huruf T di logo: tombol utama, FAB, ikon baris, tab aktif, chip terpilih, tautan, switch |
| `kPrimarySoft` | `#EBEBFC` | Latar item terpilih, indikator tab, tombol sekunder, avatar |
| `kViolet` | `#8B3DF5` | Ujung ungu logo, hanya di dekat logo |
| `kPremiumSoft` / `kPremiumText` | `#FBF1D3` / `#6E4B00` | Lencana dan info Premium |
| `kSuccess` / `kError` / `kWarning` | `#1E7A4F` / `#B42318` / `#8A5300` | Status |

Tidak ada gradien selain logo. Kategori surat tidak diberi warna berbeda.

## Tipografi

- Judul: **Newsreader** (serif, SIL OFL, dibundel di `assets/fonts`).
  `kDisplay` 32 untuk judul halaman, `kTitleLarge` 26, `kTitle` 21,
  `kSectionTitle` 19, semuanya 600.
- Isi dan label: Plus Jakarta Sans lewat `google_fonts`. `kLabel` 15/600,
  `kBody` 14, `kCaption` 13/500, `kOverline` 11.5 kapital untuk label grup.
- Angka memakai `FontFeature.tabularFigures()`.

## Bentuk dan jarak

- Daftar adalah baris polos (`PlainRow`) di atas kanvas, dipisah garis rambut
  (`RowDivider`) yang menjorok sejajar teks. Tidak ada kartu putih per baris.
- Pengelompokan yang benar-benar perlu memakai blok cekung
  (`AppTheme.cardDecoration()`), tanpa garis tepi dan tanpa bayangan.
- Ikon di baris berupa ikon garis biru brand ukuran 20, tanpa kotak berwarna.
- Bayangan hanya untuk kertas (`kShadowPaper`) dan elemen melayang.
- Radius: 3 kertas, 6 lencana, 10 input dan tombol, 14 blok, 18 sheet.
- Jarak (grid 4pt): tepi layar 20, antar item 8, judul bagian ke isi 8,
  antar bagian 24 sampai 32, tinggi baris minimal 56.

## Komponen

- Tab utama: app bar hanya berisi logo + "Terator" (serif) dan tombol Premium;
  judul halaman ada di badan layar sebagai `PageTitle`.
- Layar turunan: `AppTheme.modernAppBar` dengan judul sans kecil.
- Navigasi bawah sewarna kanvas dengan satu garis rambut di atasnya; tab aktif
  biru dengan indikator `kPrimarySoft`.
- Tombol utama biru brand (`AppTheme.primaryButton`), satu per layar. Tombol
  sekunder berisian tint biru (`kPrimarySoft`).
- Avatar akun: monogram serif biru di atas `kPrimarySoft` (`AppTheme.avatarInitial`).
- Ikon: Lucide (`lucide_icons_flutter`) saja.
- State kosong: `EmptyState` (ikon tipis, judul serif, satu kalimat, satu aksi).

## Mode gelap

Belum ada. Surat adalah kertas putih, jadi aplikasi tetap terang. Ini
keputusan yang dicatat, bukan lupa.

## Wireframe Beranda (HP 360)

```
┌────────────────────────────┐
│ [T] Terator       Premium  │
│ Selamat pagi               │
│ Mau buat surat apa         │  serif 32
│ hari ini?                  │
│ [ Cari template...       ] │  cekung
│                            │
│ Sering dipakai             │  serif 21
│ ▭  ▭  ▭  ▭                 │  lembar kertas
│ Kategori                   │
│ ⌂ Sekolah     17 template >│  baris polos
│ ───────────────────────────│
│ ⌂ Pekerjaan   16 template >│
├────────────────────────────┤
│ Beranda  File  Akun  Atur  │
└────────────────────────────┘
```
