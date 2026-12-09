# Terator design system

Terator dipakai pelajar, pencari kerja, perangkat desa dan kantor kecil yang
butuh surat resmi hari ini, di HP Android kelas menengah. Layar aplikasi adalah
layar kerja: cari template, isi data, ekspor PDF. Kejelasan lebih penting dari
dekorasi.

## Konsep: Fluent 2

Tampilan mengikuti Fluent 2, bahasa desain aplikasi Microsoft (Outlook, To Do,
Word dan Office mobile), atas permintaan pemilik produk. Pengguna sudah akrab
dengan Word dan Office untuk membuat surat, jadi pola yang sama terasa familier:
kanvas abu-abu muda, kartu putih berbayang tipis, satu warna brand, huruf
Segoe-style.

Warna brand tetap biru huruf T di logo Terator (`kPrimary`), dipakai di tempat
Fluent memakai warna brand-nya.

**Elemen yang diingat:** template dan surat tampil sebagai lembar kertas
(`PaperThumbnail`), di Beranda sebagai kartu dokumen seperti daftar file Office.

## Warna (`lib/core/styles.dart`)

| Token | Hex | Peran |
|---|---|---|
| `kSurface` | `#F5F5F5` | Kanvas semua layar (Fluent neutral background 3) |
| `kCardWhite` | `#FFFFFF` | Kartu, input, kotak cari, sheet, dialog, kertas surat |
| `kSurfaceVariant` | `#EBEBEB` | Isian halus: chip tidak terpilih, skeleton, strip pratinjau |
| `kBorder` | `#E0E0E0` | Pemisah antar baris di dalam kartu dan garis di atas bar bawah. Bukan bingkai kotak |
| `kInk` | `#242424` | Teks utama (Fluent foreground 1) |
| `kTextSecondary` | `#424242` | Paragraf (foreground 2) |
| `kTextMuted` | `#616161` | Keterangan, header grup (foreground 3) |
| `kPrimary` | `#3B3FE6` | Biru logo: tombol utama, ikon baris, tab aktif, chip terpilih, tautan, garis fokus |
| `kPrimarySoft` | `#EBEBFC` | Item terpilih, tombol sekunder, avatar |
| `kPremiumSoft` / `kPremiumText` | `#FBF1D3` / `#6E4B00` | Lencana dan info Premium |
| `kSuccess` / `kError` / `kWarning` | `#0E700E` / `#C50F1F` / `#8A3707` | Status |

Tidak ada gradien selain logo.

## Tipografi

**Roboto** (Apache 2.0), dibundel di `assets/fonts` supaya tampil sama di
semua perangkat tanpa internet, dipasang sebagai font aplikasi. Skala: `kDisplay` 28/600, `kTitleLarge` 24/600, `kTitle` 20/600,
`kSectionTitle` 16/600, `kLabel` 16/400 (teks utama baris), `kBody` 14,
`kCaption` 13, `kOverline` 14/600 abu-abu untuk header grup. Gaya yang dipasang
di `ButtonStyle`/`TabBar` harus menyebut `fontFamily: kFontFamily` karena tidak
mewarisi font tema.

## Bentuk dan jarak

- Baris (`PlainRow`) dikelompokkan dalam kartu putih (`CardGroup`), dipisah
  `RowDivider` yang menjorok sejajar teks.
- Kartu: putih, radius 8, `kShadowCard` (bayangan tipis dan lebar, nyaris tak terlihat). Tanpa garis tepi.
- Radius: 2 kertas, 4 kontrol kecil, 6 tombol dan input, 8 kartu, 12 sheet.
- Input: isian putih tanpa garis tepi; saat fokus muncul garis bawah biru 2 px
  (ciri khas Fluent).
- Jarak (grid 4pt): tepi layar 16, antar item 8, header grup ke kartu 8, antar
  grup 24, tinggi baris minimal 56.

## Komponen

- Tab utama: app bar berisi logo + "Terator" dan tombol Premium; judul halaman
  di badan layar (`PageTitle`, 28/600).
- Layar turunan: `AppTheme.modernAppBar`, judul 18/600 rata kiri.
- Navigasi bawah mengambang: pil putih dengan `kShadowFloating`, hanya ikon
  (label ada di tooltip dan pembaca layar). Tab aktif berupa ikon biru di atas
  latar `kPrimarySoft`. Halaman bergulir di belakangnya (`extendBody`), jadi
  setiap daftar tab menambah `MediaQuery.paddingOf(context).bottom` di akhir.
- Tombol utama biru brand (`AppTheme.primaryButton`, tinggi 48), satu per
  layar. Tombol sekunder berisian `kPrimarySoft`.
- Avatar akun: inisial biru di atas `kPrimarySoft` (`AppTheme.avatarInitial`).
- Ikon: Lucide (`lucide_icons_flutter`) saja, biru di baris, abu-abu untuk
  chevron.
- State kosong: `EmptyState` (ikon, judul, satu kalimat, satu aksi).

## Mode gelap

Belum ada. Surat adalah kertas putih, jadi aplikasi tetap terang. Ini
keputusan yang dicatat, bukan lupa.

## Wireframe Beranda (HP 360)

```
┌────────────────────────────┐
│ [T] Terator       Premium  │
│ Selamat pagi               │
│ Mau buat surat apa hari    │  28/600
│ ini?                       │
│ ┌ Cari template...       ┐ │  kotak putih
│ Sering dipakai             │
│ ┌──────┐ ┌──────┐ ┌──────┐ │  kartu dokumen
│ │ ▭    │ │ ▭    │ │ ▭    │ │
│ │Judul │ │Judul │ │Judul │ │
│ └──────┘ └──────┘ └──────┘ │
│ Kategori                   │
│ ┌────────────────────────┐ │  CardGroup
│ │ ⌂ Sekolah  17 template>│ │
│ │ ───────────────────────│ │
│ │ ⌂ Pekerjaan 16 templ. >│ │
│ └────────────────────────┘ │
├────────────────────────────┤
│ Beranda  File  Akun  Atur  │
└────────────────────────────┘
```
