import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPerjanjianGadaiVariables = [
  LetterVariable(
      key: 'hari_tanggal_perjanjian',
      label: 'Hari/Tanggal Perjanjian',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'nik_pihak_pertama',
      label: 'NIK Pihak Pertama',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'nama_pihak_kedua',
      label: 'Nama Pihak Kedua',
      hint: 'Penerima gadai'),
  LetterVariable(
      key: 'nik_pihak_kedua',
      label: 'NIK Pihak Kedua',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'alamat_pihak_kedua',
      label: 'Alamat Pihak Kedua',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'barang_gadai',
      label: 'Barang yang Digadaikan',
      type: LetterVariableType.multiline,
      hint:
          'mis. Sepeda motor Honda Beat 2020, No. Pol B 1234 XYZ, beserta BPKB'),
  LetterVariable(
      key: 'nominal_gadai',
      label: 'Nominal Uang Gadai',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'terbilang', label: 'Terbilang', hint: 'mis. Lima juta rupiah'),
  LetterVariable(
      key: 'jangka_waktu',
      label: 'Jangka Waktu (Bulan)',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'tanggal_mulai',
      label: 'Tanggal Mulai',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_berakhir',
      label: 'Tanggal Berakhir',
      type: LetterVariableType.date),
];

String suratPerjanjianGadai(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERJANJIAN GADAI</b>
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
            <td style="white-space: nowrap">Nomor Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>PIHAK PERTAMA</b> (Pemberi Gadai).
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
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>PIHAK KEDUA</b> (Penerima Gadai).
    </p>
    <p style="text-align: justify; ">
      Kedua belah pihak sepakat untuk mengadakan perjanjian gadai dengan ketentuan sebagai berikut:
    </p>
    <p style="text-align: center;"><b>Pasal 1<br>Objek Gadai</b></p>
    <p style="text-align: justify; ">
      PIHAK PERTAMA menyerahkan kepada PIHAK KEDUA barang miliknya yang sah sebagai jaminan gadai, yaitu: ${fillVar(vars, 'barang_gadai', '... (Barang yang Digadaikan)')}.
    </p>
    <p style="text-align: center;"><b>Pasal 2<br>Nilai Gadai</b></p>
    <p style="text-align: justify; ">
      Atas penyerahan barang tersebut, PIHAK KEDUA menyerahkan uang kepada PIHAK PERTAMA sebesar ${fillVar(vars, 'nominal_gadai', 'Rp ... (Nominal Uang Gadai)', prefix: 'Rp ')} (${fillVar(vars, 'terbilang', '... (Terbilang)')}), yang telah diterima penuh oleh PIHAK PERTAMA pada saat perjanjian ini ditandatangani.
    </p>
    <p style="text-align: center;"><b>Pasal 3<br>Jangka Waktu</b></p>
    <p style="text-align: justify; ">
      Perjanjian gadai ini berlaku selama ${fillVar(vars, 'jangka_waktu', '... (Jangka Waktu (Bulan))')} bulan, terhitung sejak tanggal ${fillVar(vars, 'tanggal_mulai', '... (Tanggal Mulai)')} sampai dengan tanggal ${fillVar(vars, 'tanggal_berakhir', '... (Tanggal Berakhir)')}. PIHAK PERTAMA dapat menebus barang gadai sewaktu-waktu sebelum jangka waktu berakhir dengan mengembalikan seluruh uang gadai, dan PIHAK KEDUA wajib menyerahkan kembali barang tersebut dalam keadaan seperti semula.
    </p>
    <p style="text-align: center;"><b>Pasal 4<br>Kewajiban Penerima Gadai</b></p>
    <p style="text-align: justify; ">
      Selama masa gadai, PIHAK KEDUA wajib menjaga dan merawat barang gadai dengan baik, serta tidak diperkenankan menjual, menyewakan, atau memindahtangankan barang tersebut tanpa persetujuan tertulis dari PIHAK PERTAMA. Kerusakan atau kehilangan barang akibat kelalaian PIHAK KEDUA menjadi tanggung jawab PIHAK KEDUA.
    </p>
    <p style="text-align: center;"><b>Pasal 5<br>Penyelesaian</b></p>
    <p style="text-align: justify; ">
      Apabila sampai batas waktu yang ditentukan PIHAK PERTAMA belum dapat menebus barang gadai, kedua belah pihak akan bermusyawarah untuk memperpanjang perjanjian atau menjual barang gadai. Penjualan hanya dapat dilakukan dengan persetujuan tertulis PIHAK PERTAMA, dan apabila hasil penjualan melebihi uang gadai, kelebihannya wajib dikembalikan kepada PIHAK PERTAMA.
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
            ${img ?? '<br><br><br><br><br>'}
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
