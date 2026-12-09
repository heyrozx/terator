import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanKerjaJarakJauhVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'tanggal_mulai',
      label: 'Tanggal Mulai',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_selesai',
      label: 'Tanggal Selesai',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'pola_kerja',
      label: 'Pola Kerja',
      hint: 'mis. Penuh dari rumah/3 hari WFH dan 2 hari di kantor'),
  LetterVariable(
      key: 'lokasi_kerja',
      label: 'Lokasi Bekerja',
      type: LetterVariableType.multiline,
      hint: 'mis. Alamat rumah di Bogor'),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Permohonan',
      type: LetterVariableType.multiline,
      hint: 'mis. Mendampingi orang tua yang sedang dirawat'),
];

String suratPermohonanKerjaJarakJauh(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Bekerja Jarak Jauh (Work From Home)</b>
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
          <tr>
            <td style="white-space: nowrap">Email</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.email ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan untuk bekerja jarak jauh (work from home) terhitung sejak tanggal ${fillVar(vars, 'tanggal_mulai', '... (Tanggal Mulai)')} sampai dengan ${fillVar(vars, 'tanggal_selesai', '... (Tanggal Selesai)')} dengan pola kerja ${fillVar(vars, 'pola_kerja', '... (Pola Kerja)')}. Selama periode tersebut saya akan bekerja dari ${fillVar(vars, 'lokasi_kerja', '... (Lokasi Bekerja)')}.
    </p>
    <p style="text-align: justify; ">
      Adapun alasan permohonan ini adalah ${fillVar(vars, 'alasan', '... (Alasan Permohonan)')}.
    </p>
    <p style="text-align: justify; ">
      Selama bekerja jarak jauh, saya berkomitmen untuk:
    </p>
    <ul>
      <li>Tetap bekerja sesuai jam kerja yang berlaku dan dapat dihubungi melalui telepon, email, maupun aplikasi kerja perusahaan;</li>
      <li>Menyelesaikan seluruh tugas dan target kerja tepat waktu serta melaporkan perkembangannya kepada atasan secara berkala;</li>
      <li>Menjaga kerahasiaan data dan keamanan perangkat kerja perusahaan;</li>
      <li>Hadir ke kantor apabila sewaktu-waktu diperlukan oleh atasan atau perusahaan.</li>
    </ul>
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
