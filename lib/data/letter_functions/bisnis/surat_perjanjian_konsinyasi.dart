import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPerjanjianKonsinyasiVariables = [
  LetterVariable(key: 'nama_pihak_kedua', label: 'Nama Pemilik Toko'),
  LetterVariable(key: 'nama_toko', label: 'Nama Toko'),
  LetterVariable(
      key: 'alamat_toko',
      label: 'Alamat Toko',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'telepon_pihak_kedua', label: 'No. Telepon Toko'),
  LetterVariable(
      key: 'jenis_barang',
      label: 'Jenis Barang',
      hint: 'mis. keripik singkong kemasan 250 gram'),
  LetterVariable(
      key: 'komisi',
      label: 'Komisi Penjualan',
      hint: 'mis. 15% dari harga jual'),
  LetterVariable(
      key: 'periode_laporan',
      label: 'Periode Laporan dan Pembayaran',
      type: LetterVariableType.choice,
      options: ['setiap minggu', 'setiap dua minggu', 'setiap bulan']),
  LetterVariable(
      key: 'jangka_waktu', label: 'Jangka Waktu', hint: 'mis. 3 (tiga) bulan'),
  LetterVariable(
      key: 'tanggal_mulai',
      label: 'Tanggal Mulai Berlaku',
      type: LetterVariableType.date),
];

String suratPerjanjianKonsinyasi(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERJANJIAN KONSINYASI (TITIP JUAL)</b>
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
      Selanjutnya disebut <b>PIHAK PERTAMA</b> (Pemilik Barang), dan:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_pihak_kedua', '... (Nama Pemilik Toko)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nama Toko</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_toko', '... (Nama Toko)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_toko', '... (Alamat Toko)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'telepon_pihak_kedua', '... (No. Telepon Toko)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut <b>PIHAK KEDUA</b> (Penerima Titipan). Kedua belah pihak sepakat untuk mengadakan perjanjian konsinyasi dengan ketentuan sebagai berikut:
    </p>
    <p style="text-align: justify; "><b>Pasal 1 - Barang Titipan</b></p>
    <p style="text-align: justify; ">
      PIHAK PERTAMA menitipkan ${fillVar(vars, 'jenis_barang', '... (Jenis Barang)')} kepada PIHAK KEDUA untuk dijualkan, dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="1" style="width:100%">
        <tbody>
          <tr>
            <td style="text-align: center;"><b>No</b></td>
            <td style="text-align: center;"><b>Nama Barang</b></td>
            <td style="text-align: center;"><b>Jumlah</b></td>
            <td style="text-align: center;"><b>Harga Jual</b></td>
          </tr>
          <tr>
            <td style="text-align: center;">1</td>
            <td><b>... (Nama Barang)</b></td>
            <td style="text-align: center;"><b>...</b></td>
            <td><b>Rp ...</b></td>
          </tr>
          <tr>
            <td style="text-align: center;">2</td>
            <td><b>... (Nama Barang)</b></td>
            <td style="text-align: center;"><b>...</b></td>
            <td><b>Rp ...</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; "><b>Pasal 2 - Harga dan Komisi</b></p>
    <p style="text-align: justify; ">
      Barang dijual sesuai harga jual yang tercantum di atas. Atas setiap barang yang terjual, PIHAK KEDUA berhak atas komisi sebesar ${fillVar(vars, 'komisi', '... (Komisi Penjualan)')}.
    </p>
    <p style="text-align: justify; "><b>Pasal 3 - Laporan dan Pembayaran</b></p>
    <p style="text-align: justify; ">
      PIHAK KEDUA wajib memberikan laporan penjualan dan menyetorkan hasil penjualan setelah dikurangi komisi kepada PIHAK PERTAMA ${fillVar(vars, 'periode_laporan', '... (Periode Laporan dan Pembayaran)')}.
    </p>
    <p style="text-align: justify; "><b>Pasal 4 - Tanggung Jawab atas Barang</b></p>
    <p style="text-align: justify; ">
      Kepemilikan barang tetap berada pada PIHAK PERTAMA sampai barang terjual. PIHAK KEDUA wajib menyimpan dan memajang barang dengan baik. Kehilangan atau kerusakan barang yang disebabkan oleh kelalaian PIHAK KEDUA menjadi tanggung jawab PIHAK KEDUA. Barang yang rusak karena cacat produksi atau kedaluwarsa menjadi tanggung jawab PIHAK PERTAMA.
    </p>
    <p style="text-align: justify; "><b>Pasal 5 - Jangka Waktu dan Penarikan Barang</b></p>
    <p style="text-align: justify; ">
      Perjanjian ini berlaku selama ${fillVar(vars, 'jangka_waktu', '... (Jangka Waktu)')} terhitung sejak tanggal ${fillVar(vars, 'tanggal_mulai', '... (Tanggal Mulai Berlaku)')} dan dapat diperpanjang atas kesepakatan kedua belah pihak. Pada akhir masa perjanjian, barang yang belum terjual dikembalikan kepada PIHAK PERTAMA dalam keadaan baik.
    </p>
    <p style="text-align: justify; "><b>Pasal 6 - Penyelesaian Perselisihan</b></p>
    <p style="text-align: justify; ">
      Apabila terjadi perselisihan, kedua belah pihak sepakat untuk menyelesaikannya secara musyawarah untuk mufakat.
    </p>
    <p style="text-align: justify; ">
      Demikian surat perjanjian ini dibuat dalam rangkap dua yang memiliki kekuatan hukum yang sama dan ditandatangani oleh kedua belah pihak tanpa paksaan dari pihak mana pun.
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
              <span style="white-space: nowrap">${fillVar(vars, 'nama_pihak_kedua', '... (Nama Pemilik Toko)')}</span>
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
