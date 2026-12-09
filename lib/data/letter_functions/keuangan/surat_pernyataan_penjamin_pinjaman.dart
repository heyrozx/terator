import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanPenjaminPinjamanVariables = [
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(key: 'pekerjaan', label: 'Pekerjaan'),
  LetterVariable(key: 'nama_peminjam', label: 'Nama Peminjam'),
  LetterVariable(
      key: 'nik_peminjam',
      label: 'NIK Peminjam',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'hubungan_dengan_peminjam',
      label: 'Hubungan dengan Peminjam',
      hint: 'mis. Saudara kandung'),
  LetterVariable(
      key: 'alamat_peminjam',
      label: 'Alamat Peminjam',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'nama_pemberi_pinjaman',
      label: 'Nama Pemberi Pinjaman',
      hint: 'mis. Koperasi Simpan Pinjam Sejahtera'),
  LetterVariable(
      key: 'nominal_pinjaman',
      label: 'Nominal Pinjaman',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'jangka_waktu',
      label: 'Jangka Waktu (Bulan)',
      type: LetterVariableType.number),
];

String suratPernyataanPenjaminPinjaman(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN PENJAMIN PINJAMAN</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Saya yang bertanda tangan di bawah ini:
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
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat / Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan', '... (Pekerjaan)')}</td>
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
      Dengan ini menyatakan bersedia menjadi penjamin atas pinjaman yang diajukan oleh:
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
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_peminjam', '... (NIK Peminjam)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Hubungan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan_dengan_peminjam', '... (Hubungan dengan Peminjam)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_peminjam', '... (Alamat Peminjam)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      kepada ${fillVar(vars, 'nama_pemberi_pinjaman', '... (Nama Pemberi Pinjaman)')} sebesar ${fillVar(vars, 'nominal_pinjaman', 'Rp ... (Nominal Pinjaman)', prefix: 'Rp ')} dengan jangka waktu ${fillVar(vars, 'jangka_waktu', '... (Jangka Waktu (Bulan))')} bulan.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan penjaminan tersebut, saya menyatakan:
    </p>
    <ul>
      <li style="text-align: justify; ">Apabila peminjam lalai atau tidak mampu memenuhi kewajibannya, saya bersedia menanggung dan melunasi sisa kewajiban pinjaman tersebut sesuai perjanjian yang berlaku.</li>
      <li style="text-align: justify; ">Saya tidak akan menarik kembali penjaminan ini sebelum seluruh kewajiban peminjam dinyatakan lunas.</li>
      <li style="text-align: justify; ">Saya telah membaca dan memahami ketentuan pinjaman yang diajukan oleh peminjam.</li>
      <li style="text-align: justify; ">Seluruh data yang saya berikan dalam surat pernyataan ini adalah benar.</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini saya buat dengan sebenar-benarnya, dalam keadaan sadar dan tanpa paksaan dari pihak manapun, untuk dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Yang menyatakan (Penjamin),</span>
          </td>
        </tr>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? '<br><br><br><br><br>'}
          </td>
        </tr>
        <tr>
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
