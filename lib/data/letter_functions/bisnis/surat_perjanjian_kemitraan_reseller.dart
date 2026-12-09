import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPerjanjianKemitraanResellerVariables = [
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Merek Anda'),
  LetterVariable(key: 'nama_reseller', label: 'Nama Reseller'),
  LetterVariable(key: 'nik_reseller', label: 'NIK Reseller'),
  LetterVariable(
      key: 'alamat_reseller',
      label: 'Alamat Reseller',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'telepon_reseller', label: 'No. Telepon Reseller'),
  LetterVariable(
      key: 'jenis_produk',
      label: 'Jenis Produk',
      hint: 'mis. produk hijab dan pakaian muslim'),
  LetterVariable(
      key: 'besaran_diskon',
      label: 'Potongan Harga Reseller',
      hint: 'mis. 20% dari harga jual eceran'),
  LetterVariable(
      key: 'minimal_order',
      label: 'Minimal Pembelian',
      hint: 'mis. 10 pcs per transaksi'),
  LetterVariable(
      key: 'wilayah_pemasaran',
      label: 'Wilayah Pemasaran',
      hint: 'mis. Kota Bandung dan sekitarnya'),
  LetterVariable(
      key: 'jangka_waktu', label: 'Jangka Waktu', hint: 'mis. 1 (satu) tahun'),
  LetterVariable(
      key: 'tanggal_mulai',
      label: 'Tanggal Mulai Berlaku',
      type: LetterVariableType.date),
];

String suratPerjanjianKemitraanReseller(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERJANJIAN KEMITRAAN RESELLER</b>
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
            <td style="white-space: nowrap">Nama Usaha</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Merek Anda)')}</td>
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
      Selanjutnya disebut <b>PIHAK PERTAMA</b> (Pemilik Produk), dan:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_reseller', '... (Nama Reseller)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_reseller', '... (NIK Reseller)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_reseller', '... (Alamat Reseller)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'telepon_reseller', '... (No. Telepon Reseller)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut <b>PIHAK KEDUA</b> (Reseller). Kedua belah pihak sepakat untuk mengadakan perjanjian kemitraan reseller dengan ketentuan sebagai berikut:
    </p>
    <p style="text-align: justify; "><b>Pasal 1 - Ruang Lingkup</b></p>
    <p style="text-align: justify; ">
      PIHAK PERTAMA menunjuk PIHAK KEDUA sebagai reseller untuk memasarkan dan menjual ${fillVar(vars, 'jenis_produk', '... (Jenis Produk)')} milik PIHAK PERTAMA di wilayah ${fillVar(vars, 'wilayah_pemasaran', '... (Wilayah Pemasaran)')}.
    </p>
    <p style="text-align: justify; "><b>Pasal 2 - Harga dan Pembelian</b></p>
    <p style="text-align: justify; ">
      PIHAK KEDUA berhak memperoleh potongan harga sebesar ${fillVar(vars, 'besaran_diskon', '... (Potongan Harga Reseller)')} dengan ketentuan minimal pembelian ${fillVar(vars, 'minimal_order', '... (Minimal Pembelian)')}. Pembayaran dilakukan di muka sebelum barang dikirimkan, kecuali disepakati lain secara tertulis.
    </p>
    <p style="text-align: justify; "><b>Pasal 3 - Kewajiban Pihak Pertama</b></p>
    <ul>
      <li>Menyediakan produk dengan kualitas sesuai standar yang telah ditetapkan;</li>
      <li>Memberikan informasi produk, daftar harga, dan materi promosi kepada PIHAK KEDUA;</li>
      <li>Memberitahukan setiap perubahan harga paling lambat 7 (tujuh) hari sebelum berlaku.</li>
    </ul>
    <p style="text-align: justify; "><b>Pasal 4 - Kewajiban Pihak Kedua</b></p>
    <ul>
      <li>Menjual produk tidak di bawah harga eceran yang ditetapkan PIHAK PERTAMA;</li>
      <li>Menjaga nama baik merek dan tidak memberikan informasi yang menyesatkan kepada konsumen;</li>
      <li>Tidak menjual produk tiruan atau produk sejenis yang mengatasnamakan merek PIHAK PERTAMA.</li>
    </ul>
    <p style="text-align: justify; "><b>Pasal 5 - Retur Barang</b></p>
    <p style="text-align: justify; ">
      Retur hanya dapat dilakukan atas barang yang cacat produksi dan dilaporkan paling lambat 3 (tiga) hari setelah barang diterima oleh PIHAK KEDUA.
    </p>
    <p style="text-align: justify; "><b>Pasal 6 - Jangka Waktu dan Pengakhiran</b></p>
    <p style="text-align: justify; ">
      Perjanjian ini berlaku selama ${fillVar(vars, 'jangka_waktu', '... (Jangka Waktu)')} terhitung sejak tanggal ${fillVar(vars, 'tanggal_mulai', '... (Tanggal Mulai Berlaku)')} dan dapat diperpanjang atas kesepakatan kedua belah pihak. Apabila salah satu pihak melanggar ketentuan dalam perjanjian ini, pihak lainnya berhak mengakhiri perjanjian dengan pemberitahuan tertulis.
    </p>
    <p style="text-align: justify; "><b>Pasal 7 - Penyelesaian Perselisihan</b></p>
    <p style="text-align: justify; ">
      Apabila terjadi perselisihan, kedua belah pihak sepakat untuk menyelesaikannya secara musyawarah untuk mufakat.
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
              <span style="white-space: nowrap">${fillVar(vars, 'nama_reseller', '... (Nama Reseller)')}</span>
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
