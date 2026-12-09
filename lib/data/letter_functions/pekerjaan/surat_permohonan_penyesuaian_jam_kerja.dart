import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPenyesuaianJamKerjaVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'jam_kerja_saat_ini',
      label: 'Jam Kerja Saat Ini',
      hint: 'mis. Pukul 08.00 - 17.00 WIB'),
  LetterVariable(
      key: 'jam_kerja_diajukan',
      label: 'Jam Kerja yang Diajukan',
      hint: 'mis. Pukul 07.00 - 16.00 WIB'),
  LetterVariable(
      key: 'tanggal_mulai',
      label: 'Berlaku Mulai Tanggal',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'jangka_waktu',
      label: 'Jangka Waktu',
      hint: 'mis. 3 (tiga) bulan/sampai pemberitahuan lebih lanjut'),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Permohonan',
      type: LetterVariableType.multiline,
      hint: 'mis. Mengantar anak sekolah/Mengikuti perkuliahan kelas malam'),
];

String suratPermohonanPenyesuaianJamKerja(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Penyesuaian Jam Kerja</b>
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
          <tr>
            <td style="white-space: nowrap">No. Telp</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan penyesuaian jam kerja dari semula ${fillVar(vars, 'jam_kerja_saat_ini', '... (Jam Kerja Saat Ini)')} menjadi ${fillVar(vars, 'jam_kerja_diajukan', '... (Jam Kerja yang Diajukan)')}, berlaku mulai tanggal ${fillVar(vars, 'tanggal_mulai', '... (Berlaku Mulai Tanggal)')} untuk jangka waktu ${fillVar(vars, 'jangka_waktu', '... (Jangka Waktu)')}.
    </p>
    <p style="text-align: justify; ">
      Adapun alasan permohonan ini adalah ${fillVar(vars, 'alasan', '... (Alasan Permohonan)')}.
    </p>
    <p style="text-align: justify; ">
      Penyesuaian ini tidak mengurangi jumlah jam kerja saya dalam satu hari maupun satu minggu. Saya tetap berkomitmen menyelesaikan seluruh tanggung jawab pekerjaan, berkoordinasi dengan rekan satu tim, serta bersedia hadir di luar jam tersebut apabila terdapat keperluan mendesak dari perusahaan.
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
