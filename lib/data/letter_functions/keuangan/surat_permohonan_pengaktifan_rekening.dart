import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPengaktifanRekeningVariables = [
  LetterVariable(key: 'nama_bank', label: 'Nama Bank'),
  LetterVariable(
      key: 'nama_cabang', label: 'Kantor Cabang', hint: 'mis. KCP Sudirman'),
  LetterVariable(
      key: 'nomor_rekening',
      label: 'Nomor Rekening',
      type: LetterVariableType.number),
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Rekening Tidak Aktif',
      type: LetterVariableType.multiline,
      hint: 'mis. Tidak ada transaksi selama lebih dari satu tahun'),
];

String suratPermohonanPengaktifanRekening(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Pimpinan ${fillVar(vars, 'nama_bank', '... (Nama Bank)')}<br>${fillVar(vars, 'nama_cabang', '... (Kantor Cabang)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Pengaktifan Kembali Rekening</b></p>
    <p><br></p>
    <p style="text-align: justify; ">
      Dengan Hormat,
    </p>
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
            <td style="white-space: nowrap">Nomor Rekening</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_rekening', '... (Nomor Rekening)')}</td>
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
          <tr>
            <td style="white-space: nowrap">Email</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.email ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adalah pemilik rekening tersebut di atas pada ${fillVar(vars, 'nama_bank', '... (Nama Bank)')} ${fillVar(vars, 'nama_cabang', '... (Kantor Cabang)')}. Saat ini rekening saya berstatus tidak aktif (dormant) dikarenakan ${fillVar(vars, 'alasan', '... (Alasan Rekening Tidak Aktif)')}.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, saya mengajukan permohonan agar rekening saya dapat diaktifkan kembali sehingga dapat digunakan untuk bertransaksi seperti semula. Saya bersedia memenuhi persyaratan dan menanggung biaya administrasi sesuai ketentuan yang berlaku.
    </p>
    <p style="text-align: justify; ">
      Sebagai kelengkapan, bersama surat ini saya lampirkan fotokopi Kartu Tanda Penduduk (KTP), buku tabungan, dan kartu ATM.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan kerja sama Bapak/Ibu, saya ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Hormat saya,</span>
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
