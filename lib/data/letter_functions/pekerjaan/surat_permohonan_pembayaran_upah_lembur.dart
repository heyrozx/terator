import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPembayaranUpahLemburVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'periode_lembur',
      label: 'Periode Lembur',
      hint: 'mis. 1 s.d. 30 November 2026'),
  LetterVariable(
      key: 'total_jam_lembur',
      label: 'Total Jam Lembur',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'pemberi_perintah',
      label: 'Atasan Pemberi Perintah Lembur',
      hint: 'mis. Nama dan jabatan'),
  LetterVariable(
      key: 'nominal',
      label: 'Perkiraan Upah Lembur',
      type: LetterVariableType.currency),
];

String suratPermohonanPembayaranUpahLembur(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Pembayaran Upah Lembur</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pimpinan_hrd', '... (Nama Pimpinan/HRD)')}
      <br>
      ${fillVar(vars, 'nama_perusahaan', '... (Nama Perusahaan)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan hormat,</p>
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
            <td style="white-space: nowrap">NIK Karyawan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_karyawan', '... (NIK Karyawan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jabatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.position ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Divisi/Departemen</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'divisi', '... (Divisi/Departemen)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan pembayaran upah lembur atas pekerjaan yang telah saya laksanakan di luar jam kerja normal pada periode ${fillVar(vars, 'periode_lembur', '... (Periode Lembur)')}, dengan total waktu lembur sebanyak ${fillVar(vars, 'total_jam_lembur', '... (Total Jam Lembur)', suffix: ' jam')}.
    </p>
    <p style="text-align: justify; ">
      Pekerjaan lembur tersebut saya lakukan atas perintah ${fillVar(vars, 'pemberi_perintah', '... (Atasan Pemberi Perintah Lembur)')}, dengan rincian waktu sebagaimana tercatat dalam daftar hadir dan formulir lembur yang saya lampirkan bersama surat ini.
    </p>
    <p style="text-align: justify; ">
      Berdasarkan perhitungan saya sesuai ketentuan upah lembur yang berlaku, upah lembur yang menjadi hak saya adalah sebesar ${fillVar(vars, 'nominal', 'Rp ... (Perkiraan Upah Lembur)', prefix: 'Rp ')}. Saya memohon agar upah lembur tersebut dapat dibayarkan bersama gaji periode berikutnya atau sesuai kebijakan perusahaan.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan kebijaksanaan Bapak/Ibu, saya ucapkan terima kasih.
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
              <span style="white-space: nowrap">( ${account?.name ?? ''} )</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
