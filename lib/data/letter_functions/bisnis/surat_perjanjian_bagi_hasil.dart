import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPerjanjianBagiHasilVariables = [
  LetterVariable(key: 'nama_pihak_kedua', label: 'Nama Pengelola Usaha'),
  LetterVariable(key: 'nik_pihak_kedua', label: 'NIK Pengelola Usaha'),
  LetterVariable(
      key: 'alamat_pihak_kedua',
      label: 'Alamat Pengelola Usaha',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'telepon_pihak_kedua', label: 'No. Telepon Pengelola'),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha'),
  LetterVariable(
      key: 'jenis_usaha', label: 'Jenis Usaha', hint: 'mis. kedai kopi'),
  LetterVariable(
      key: 'lokasi_usaha',
      label: 'Lokasi Usaha',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'nominal_modal',
      label: 'Jumlah Modal',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'persen_pihak_pertama',
      label: 'Bagian Pemilik Modal',
      hint: 'mis. 40%'),
  LetterVariable(
      key: 'persen_pihak_kedua', label: 'Bagian Pengelola', hint: 'mis. 60%'),
  LetterVariable(
      key: 'waktu_pembagian',
      label: 'Waktu Pembagian Hasil',
      type: LetterVariableType.choice,
      options: [
        'setiap bulan',
        'setiap 3 (tiga) bulan',
        'setiap 6 (enam) bulan',
        'setiap tahun',
      ]),
  LetterVariable(
      key: 'jangka_waktu', label: 'Jangka Waktu', hint: 'mis. 2 (dua) tahun'),
  LetterVariable(
      key: 'tanggal_mulai',
      label: 'Tanggal Mulai Berlaku',
      type: LetterVariableType.date),
];

String suratPerjanjianBagiHasil(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERJANJIAN BAGI HASIL USAHA</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Pada hari ini, $dateNow2, yang bertanda tangan di bawah ini:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.name ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat / Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut <b>PIHAK PERTAMA</b> (Pemilik Modal), dan:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_pihak_kedua', '... (Nama Pengelola Usaha)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_pihak_kedua', '... (NIK Pengelola Usaha)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_pihak_kedua', '... (Alamat Pengelola Usaha)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'telepon_pihak_kedua', '... (No. Telepon Pengelola)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut <b>PIHAK KEDUA</b> (Pengelola Usaha). Kedua belah pihak sepakat untuk mengadakan perjanjian kerja sama bagi hasil dengan ketentuan sebagai berikut:
    </p>
    <p style="text-align: justify; "><b>Pasal 1 - Bidang Usaha</b></p>
    <p style="text-align: justify; ">
      Kedua belah pihak sepakat menjalankan usaha ${fillVar(vars, 'jenis_usaha', '... (Jenis Usaha)')} dengan nama ${fillVar(vars, 'nama_usaha', '... (Nama Usaha)')} yang berlokasi di ${fillVar(vars, 'lokasi_usaha', '... (Lokasi Usaha)')}.
    </p>
    <p style="text-align: justify; "><b>Pasal 2 - Modal Usaha</b></p>
    <p style="text-align: justify; ">
      PIHAK PERTAMA menyerahkan modal usaha sebesar ${fillVar(vars, 'nominal_modal', 'Rp ... (Jumlah Modal)', prefix: 'Rp ')} kepada PIHAK KEDUA. Penyerahan modal dibuktikan dengan kuitansi atau bukti transfer yang menjadi bagian tidak terpisahkan dari perjanjian ini.
    </p>
    <p style="text-align: justify; "><b>Pasal 3 - Pengelolaan Usaha</b></p>
    <p style="text-align: justify; ">
      PIHAK KEDUA bertanggung jawab atas pengelolaan usaha sehari-hari, termasuk operasional, pembelian bahan, dan pemasaran. PIHAK KEDUA wajib membuat catatan keuangan yang jujur dan dapat diperiksa sewaktu-waktu oleh PIHAK PERTAMA.
    </p>
    <p style="text-align: justify; "><b>Pasal 4 - Pembagian Hasil</b></p>
    <p style="text-align: justify; ">
      Keuntungan bersih usaha, yaitu pendapatan setelah dikurangi seluruh biaya operasional, dibagi dengan ketentuan ${fillVar(vars, 'persen_pihak_pertama', '... (Bagian Pemilik Modal)')} untuk PIHAK PERTAMA dan ${fillVar(vars, 'persen_pihak_kedua', '... (Bagian Pengelola)')} untuk PIHAK KEDUA. Pembagian hasil dilakukan ${fillVar(vars, 'waktu_pembagian', '... (Waktu Pembagian Hasil)')} disertai laporan keuangan.
    </p>
    <p style="text-align: justify; "><b>Pasal 5 - Kerugian</b></p>
    <p style="text-align: justify; ">
      Apabila usaha mengalami kerugian yang bukan disebabkan oleh kelalaian atau kesengajaan PIHAK KEDUA, kerugian ditanggung bersama sesuai proporsi pembagian hasil. Kerugian akibat kelalaian, penyalahgunaan, atau kecurangan PIHAK KEDUA sepenuhnya menjadi tanggung jawab PIHAK KEDUA.
    </p>
    <p style="text-align: justify; "><b>Pasal 6 - Jangka Waktu</b></p>
    <p style="text-align: justify; ">
      Perjanjian ini berlaku selama ${fillVar(vars, 'jangka_waktu', '... (Jangka Waktu)')} terhitung sejak tanggal ${fillVar(vars, 'tanggal_mulai', '... (Tanggal Mulai Berlaku)')} dan dapat diperpanjang atas kesepakatan kedua belah pihak. Apabila perjanjian berakhir, sisa modal dan aset usaha diperhitungkan dan dikembalikan sesuai kesepakatan kedua belah pihak.
    </p>
    <p style="text-align: justify; "><b>Pasal 7 - Penyelesaian Perselisihan</b></p>
    <p style="text-align: justify; ">
      Segala perselisihan yang timbul akan diselesaikan secara musyawarah untuk mufakat. Apabila tidak tercapai kesepakatan, kedua belah pihak sepakat menyelesaikannya melalui jalur hukum yang berlaku.
    </p>
    <p style="text-align: justify; ">
      Demikian surat perjanjian ini dibuat dalam rangkap dua, masing-masing bermeterai cukup dan memiliki kekuatan hukum yang sama, serta ditandatangani oleh kedua belah pihak dalam keadaan sadar tanpa paksaan dari pihak mana pun.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <br>
            <span style="white-space: nowrap">Pihak Kedua,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Pihak Pertama,</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            ${img == null ? '<br><br><br><br><br>' : ''}
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? ''}
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${fillVar(vars, 'nama_pihak_kedua', '... (Nama Pengelola Usaha)')}</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${account?.name ?? ''}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
