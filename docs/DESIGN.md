# Terator design system

Terator dipakai pelajar, pencari kerja, perangkat desa dan kantor kecil yang
butuh surat resmi hari ini, di HP Android kelas menengah. Layar aplikasi adalah
layar kerja: cari template, isi data, ekspor PDF. Kejelasan lebih penting dari
dekorasi.

## Konsep

**Kertas di atas meja.** Latar abu-abu hangat yang tenang, kartu putih
bergaris tipis, dan surat yang tampil sebagai lembar kertas. Warna utama adalah
biru tinta pena, warna tanda tangan di surat resmi, diambil dari goresan kiri
logo Terator.

**Elemen yang diingat:** template surat tampil sebagai lembar kertas mini
(`PaperThumbnail`), bukan kotak ikon. Pengguna melihat "surat", bukan menu.

## Warna (`lib/core/styles.dart`)

| Token | Hex | Peran |
|---|---|---|
| `kPrimary` | `#2F45D8` | Tombol utama, tautan, state aktif (biru tinta) |
| `kPrimaryDark` | `#2233A8` | Teks di atas `kPrimarySoft`, pressed |
| `kPrimarySoft` | `#ECEFFD` | Latar chip aktif, avatar, sorotan |
| `kInk` / `kTextPrimary` | `#161A2B` | Teks utama |
| `kTextSecondary` | `#4D5368` | Teks pendukung |
| `kTextMuted` | `#6B7085` | Keterangan, ikon non-aktif (AA 4.9:1 di putih) |
| `kBorder` | `#E2E4EB` | Garis kartu, pemisah |
| `kSurface` | `#F4F5F7` | Latar scaffold ("meja") |
| `kSurfaceVariant` | `#ECEEF2` | Isian input, skeleton |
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
- Elevasi: kartu datar dengan garis 1px `kBorder`. Bayangan hanya untuk lembar
  kertas (`kShadowPaper`) dan navigasi bawah.
- Jarak: 20 di tepi layar, 12 di dalam grup, 24 sampai 28 antar grup.

## Komponen

- App bar putih, judul rata kiri warna `kInk`, garis bawah 1px.
- Navigasi bawah `NavigationBar` M3 dengan label lengkap.
- Satu tombol utama per layar (`AppTheme.primaryButton`), sisanya outline atau
  teks.
- Ikon: Lucide (`lucide_icons_flutter`) saja.
- Lencana Premium: `PremiumBadge`, kuning solid dengan teks gelap.
- State kosong: `EmptyState` (ikon, judul, satu kalimat, satu aksi).

## Mode gelap

Belum ada. Surat adalah kertas putih dan situs produk juga terang, jadi
aplikasi tetap terang. Ini keputusan yang dicatat, bukan lupa.

## Wireframe (HP 360)

```
┌────────────────────────────┐
│ [logo]              [Pro]  │  app bar putih
├────────────────────────────┤
│ Selamat pagi               │
│ Mau buat surat apa?        │
│ [ Cari template surat... ] │
│ ┌─ 12 surat ─┐┌─ 2 akun ──┐ │
│ Kategori                   │
│ (ikon) Sekolah  (ikon) ... │  daftar 2 kolom
│ Sering dipakai             │
│ [kertas][kertas][kertas]   │  PaperThumbnail
├────────────────────────────┤
│ Beranda  File  Akun  Atur  │
└────────────────────────────┘
```
