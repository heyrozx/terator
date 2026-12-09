import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanMengikutiPelatihanKerjaVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'nama_pelatihan',
      label: 'Nama Pelatihan/Sertifikasi',
      hint: 'mis. Sertifikasi Ahli K3 Umum'),
  LetterVariable(key: 'penyelenggara', label: 'Penyelenggara'),
  LetterVariable(
      key: 'tanggal_pelaksanaan',
      label: 'Tanggal Pelaksanaan',
      hint: 'mis. 12 - 16 Januari 2027'),
  LetterVariable(
      key: 'tempat', label: 'Tempat Pelaksanaan', hint: 'mis. Jakarta/Daring'),
  LetterVariable(
      key: 'biaya',
      label: 'Biaya Pelatihan',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'manfaat',
      label: 'Manfaat bagi Pekerjaan',
      type: LetterVariableType.multiline,
      hint: 'mis. Meningkatkan standar keselamatan kerja di area produksi'),
];

String suratPermohonanMengikutiPelatihanKerja(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Mengikuti Pelatihan</b>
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
      Dengan ini mengajukan permohonan izin dan dukungan biaya untuk mengikuti pelatihan dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama Pelatihan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_pelatihan', '... (Nama Pelatihan/Sertifikasi)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Penyelenggara</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'penyelenggara', '... (Penyelenggara)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tanggal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_pelaksanaan', '... (Tanggal Pelaksanaan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tempat', '... (Tempat Pelaksanaan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Biaya</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'biaya', 'Rp ... (Biaya Pelatihan)', prefix: 'Rp ')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Pelatihan ini sangat relevan dengan pekerjaan saya saat ini. Pengetahuan dan keterampilan yang diperoleh diharapkan dapat ${fillVar(vars, 'manfaat', '... (Manfaat bagi Pekerjaan)')}.
    </p>
    <p style="text-align: justify; ">
      Setelah mengikuti pelatihan, saya bersedia menyampaikan laporan hasil pelatihan, membagikan materi yang diperoleh kepada rekan kerja, serta memastikan pekerjaan saya selama pelatihan berlangsung tetap tertangani dengan berkoordinasi bersama atasan dan rekan satu tim. Brosur dan rincian biaya pelatihan saya lampirkan bersama surat ini.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan dukungan Bapak/Ibu, saya ucapkan terima kasih.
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
