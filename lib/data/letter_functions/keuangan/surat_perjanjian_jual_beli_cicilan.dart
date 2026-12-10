import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPerjanjianJualBeliCicilanVariables = [
  LetterVariable(
      key: 'hari_tanggal_perjanjian',
      label: 'Hari/Tanggal Perjanjian',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'nik_pihak_pertama',
      label: 'NIK Pihak Pertama',
      type: LetterVariableType.number),
  LetterVariable(key: 'nama_pihak_kedua', label: 'Nama Pihak Kedua'),
  LetterVariable(
      key: 'nik_pihak_kedua',
      label: 'NIK Pihak Kedua',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'alamat_pihak_kedua',
      label: 'Alamat Pihak Kedua',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'telepon_pihak_kedua', label: 'Nomor Telepon Pihak Kedua'),
  LetterVariable(
      key: 'nama_barang',
      label: 'Barang yang Dijual',
      type: LetterVariableType.multiline,
      hint: 'mis. Sepeda motor Honda Vario 2022, No. Pol B 1234 XYZ'),
  LetterVariable(
      key: 'harga_barang',
      label: 'Harga Barang',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'terbilang', label: 'Terbilang', hint: 'mis. Dua belas juta rupiah'),
  LetterVariable(
      key: 'uang_muka', label: 'Uang Muka', type: LetterVariableType.currency),
  LetterVariable(
      key: 'jumlah_angsuran',
      label: 'Jumlah Angsuran (Kali)',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'nominal_angsuran',
      label: 'Nominal Angsuran per Bulan',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'tanggal_jatuh_tempo',
      label: 'Tanggal Jatuh Tempo Setiap Bulan',
      type: LetterVariableType.number,
      hint: 'mis. 10'),
];

String suratPerjanjianJualBeliCicilan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERJANJIAN JUAL BELI SECARA CICILAN</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Pada hari ini ${fillVar(vars, 'hari_tanggal_perjanjian', '... (Hari/Tanggal Perjanjian)')}, kami yang bertanda tangan di bawah ini:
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
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_pihak_pertama', '... (NIK Pihak Pertama)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>PIHAK PERTAMA</b> (Penjual).
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_pihak_kedua', '... (Nama Pihak Kedua)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_pihak_kedua', '... (NIK Pihak Kedua)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_pihak_kedua', '... (Alamat Pihak Kedua)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'telepon_pihak_kedua', '... (Nomor Telepon Pihak Kedua)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>PIHAK KEDUA</b> (Pembeli).
    </p>
    <p style="text-align: justify; ">
      Kedua belah pihak sepakat untuk mengadakan perjanjian jual beli secara cicilan dengan ketentuan sebagai berikut:
    </p>
    <p style="text-align: center;"><b>Pasal 1<br>Objek Jual Beli</b></p>
    <p style="text-align: justify; ">
      PIHAK PERTAMA menjual kepada PIHAK KEDUA, dan PIHAK KEDUA membeli dari PIHAK PERTAMA, barang berupa ${fillVar(vars, 'nama_barang', '... (Barang yang Dijual)')} dalam keadaan baik dan merupakan milik sah PIHAK PERTAMA.
    </p>
    <p style="text-align: center;"><b>Pasal 2<br>Harga dan Cara Pembayaran</b></p>
    <p style="text-align: justify; ">
      Harga barang disepakati sebesar ${fillVar(vars, 'harga_barang', 'Rp ... (Harga Barang)', prefix: 'Rp ')} (${fillVar(vars, 'terbilang', '... (Terbilang)')}). PIHAK KEDUA membayar uang muka sebesar ${fillVar(vars, 'uang_muka', 'Rp ... (Uang Muka)', prefix: 'Rp ')} pada saat perjanjian ini ditandatangani, dan sisanya dibayar secara cicilan sebanyak ${fillVar(vars, 'jumlah_angsuran', '... (Jumlah Angsuran (Kali))')} kali dengan nominal ${fillVar(vars, 'nominal_angsuran', 'Rp ... (Nominal Angsuran per Bulan)', prefix: 'Rp ')} per bulan, paling lambat setiap tanggal ${fillVar(vars, 'tanggal_jatuh_tempo', '... (Tanggal Jatuh Tempo Setiap Bulan)')}.
    </p>
    <p style="text-align: center;"><b>Pasal 3<br>Penyerahan dan Kepemilikan</b></p>
    <p style="text-align: justify; ">
      Barang diserahkan kepada PIHAK KEDUA setelah uang muka dibayar dan dapat digunakan sejak saat itu. Dokumen kepemilikan barang tetap dipegang oleh PIHAK PERTAMA dan baru diserahkan kepada PIHAK KEDUA setelah seluruh cicilan lunas.
    </p>
    <p style="text-align: center;"><b>Pasal 4<br>Kewajiban Pembeli</b></p>
    <p style="text-align: justify; ">
      Selama cicilan belum lunas, PIHAK KEDUA wajib merawat barang dengan baik dan tidak diperkenankan menjual, menggadaikan, atau memindahtangankan barang tersebut kepada pihak lain tanpa persetujuan tertulis dari PIHAK PERTAMA.
    </p>
    <p style="text-align: center;"><b>Pasal 5<br>Wanprestasi</b></p>
    <p style="text-align: justify; ">
      Apabila PIHAK KEDUA tidak membayar cicilan selama tiga bulan berturut-turut, kedua belah pihak akan bermusyawarah untuk mencari penyelesaian. Apabila musyawarah tidak mencapai kesepakatan, PIHAK PERTAMA berhak menarik kembali barang tersebut dengan memperhitungkan pembayaran yang telah diterima secara adil.
    </p>
    <p style="text-align: center;"><b>Pasal 6<br>Penutup</b></p>
    <p style="text-align: justify; ">
      Surat perjanjian ini dibuat rangkap dua, masing-masing bermeterai cukup dan mempunyai kekuatan hukum yang sama, serta ditandatangani oleh kedua belah pihak dalam keadaan sadar dan tanpa paksaan dari pihak manapun.
    </p>
    <p><br></p>
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">PIHAK PERTAMA,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">PIHAK KEDUA,</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? ''}
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            ${img == null ? '<br><br><br><br><br>' : ''}
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${account?.name ?? ''}</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${fillVar(vars, 'nama_pihak_kedua', '... (Nama Pihak Kedua)')}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
