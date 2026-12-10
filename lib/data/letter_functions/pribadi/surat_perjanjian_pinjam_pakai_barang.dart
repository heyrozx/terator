import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPerjanjianPinjamPakaiBarangVariables = [
  LetterVariable(key: 'nama_peminjam', label: 'Nama Peminjam'),
  LetterVariable(
      key: 'alamat_peminjam',
      label: 'Alamat Peminjam',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'telepon_peminjam', label: 'Nomor Telepon Peminjam'),
  LetterVariable(
      key: 'nama_barang',
      label: 'Nama Barang',
      hint: 'mis. Laptop Asus A416 warna abu-abu'),
  LetterVariable(
      key: 'kondisi_barang',
      label: 'Kondisi Barang',
      hint: 'mis. Baik, lengkap dengan charger'),
  LetterVariable(
      key: 'keperluan', label: 'Keperluan', type: LetterVariableType.multiline),
  LetterVariable(
      key: 'tanggal_mulai',
      label: 'Tanggal Mulai Pinjam',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_kembali',
      label: 'Tanggal Pengembalian',
      type: LetterVariableType.date),
];

String suratPerjanjianPinjamPakaiBarang(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERJANJIAN PINJAM PAKAI BARANG</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Yang bertanda tangan di bawah ini:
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
            <td style="white-space: nowrap">Nomor Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut <b>PIHAK PERTAMA</b> (pemilik barang).
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_peminjam', '... (Nama Peminjam)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_peminjam', '... (Alamat Peminjam)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'telepon_peminjam', '... (Nomor Telepon Peminjam)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut <b>PIHAK KEDUA</b> (peminjam).
    </p>
    <p style="text-align: justify; ">
      PIHAK PERTAMA meminjamkan kepada PIHAK KEDUA barang berupa
      ${fillVar(vars, 'nama_barang', '... (Nama Barang)')} dalam kondisi
      ${fillVar(vars, 'kondisi_barang', '... (Kondisi Barang)')} untuk keperluan
      ${fillVar(vars, 'keperluan', '... (Keperluan)')}, dengan ketentuan sebagai berikut:
    </p>
    <ul>
      <li>Barang dipinjam sejak ${fillVar(vars, 'tanggal_mulai', '... (Tanggal Mulai Pinjam)')} dan dikembalikan paling lambat ${fillVar(vars, 'tanggal_kembali', '... (Tanggal Pengembalian)')}.</li>
      <li>PIHAK KEDUA wajib menjaga barang dan hanya memakainya untuk keperluan di atas.</li>
      <li>PIHAK KEDUA tidak boleh meminjamkan, menyewakan, atau menjaminkan barang kepada pihak lain.</li>
      <li>Kerusakan atau kehilangan selama masa pinjam menjadi tanggung jawab PIHAK KEDUA, dengan perbaikan atau penggantian senilai barang.</li>
      <li>Barang dikembalikan dalam kondisi seperti saat diterima.</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat perjanjian ini dibuat dengan sadar dan tanpa paksaan dari pihak manapun, serta ditandatangani oleh kedua belah pihak.
    </p>
    <p><br></p>
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <table style="width:100%">
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">PIHAK KEDUA,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">PIHAK PERTAMA,</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <br><br><br><br><br>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? '<br><br><br><br><br>'}
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${fillVar(vars, 'nama_peminjam', '... (Nama Peminjam)')}</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.name ?? ''}</span>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
