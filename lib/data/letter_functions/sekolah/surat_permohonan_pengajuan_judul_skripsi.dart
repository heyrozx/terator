import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPengajuanJudulSkripsiVariables = [
  LetterVariable(
      key: 'nama_kaprodi',
      label: 'Nama Ketua Program Studi',
      hint: 'mis. Dr. Siti Aminah, M.Pd.'),
  LetterVariable(
      key: 'semester', label: 'Semester', type: LetterVariableType.number),
  LetterVariable(key: 'ipk', label: 'IPK Terakhir', hint: 'mis. 3,45'),
  LetterVariable(
      key: 'judul_skripsi',
      label: 'Judul Skripsi yang Diajukan',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'latar_belakang',
      label: 'Ringkasan Latar Belakang',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'calon_pembimbing',
      label: 'Usulan Dosen Pembimbing',
      hint: 'mis. Prof. Dr. Andi Wijaya, M.Si.'),
];

String suratPermohonanPengajuanJudulSkripsi(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Pengajuan Judul Skripsi</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_kaprodi', '... (Nama Ketua Program Studi)')}
      <br>
      Ketua Program Studi ${account?.educationStudyProgram ?? ''}
      <br>
      ${account?.educationFaculty ?? ''} ${account?.educationInstitution ?? ''}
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
            <td style="white-space: nowrap">NIM</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationNumber ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Fakultas</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationFaculty ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Program Studi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationStudyProgram ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Semester</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'semester', '... (Semester)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">IPK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'ipk', '... (IPK Terakhir)')}</td>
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
      Dengan ini mengajukan permohonan persetujuan judul skripsi sebagai syarat untuk menyelesaikan pendidikan Strata Satu (S1) dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Judul Skripsi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'judul_skripsi', '... (Judul Skripsi yang Diajukan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Latar Belakang</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'latar_belakang', '... (Ringkasan Latar Belakang)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Usulan Pembimbing</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'calon_pembimbing', '... (Usulan Dosen Pembimbing)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Saya menyatakan bahwa judul yang saya ajukan belum pernah diteliti sebelumnya di program studi ini. Bersama surat ini saya lampirkan transkrip nilai sementara, kartu bimbingan akademik, dan draf proposal penelitian sebagai bahan pertimbangan.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Besar harapan saya agar Bapak/Ibu berkenan menyetujui judul yang saya ajukan. Atas perhatian dan bimbingannya, saya ucapkan terima kasih.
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
