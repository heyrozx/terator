import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPenggantianDosenPembimbingVariables =
    [
  LetterVariable(key: 'nama_kaprodi', label: 'Nama Ketua Program Studi'),
  LetterVariable(key: 'judul_skripsi', label: 'Judul Skripsi'),
  LetterVariable(
      key: 'dosen_pembimbing_lama', label: 'Dosen Pembimbing Saat Ini'),
  LetterVariable(
      key: 'dosen_pembimbing_usulan', label: 'Dosen Pembimbing yang Diusulkan'),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Penggantian',
      type: LetterVariableType.multiline,
      hint:
          'mis. Dosen pembimbing sedang tugas belajar/perubahan topik penelitian'),
];

String suratPermohonanPenggantianDosenPembimbing(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Penggantian Dosen Pembimbing</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_kaprodi', '... (Nama Ketua Program Studi)')}
      <br>
      Ketua Program Studi ${account?.educationStudyProgram ?? ''}
      <br>
      ${account?.educationInstitution ?? ''}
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
            <td style="white-space: nowrap">Semester</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationClass ?? ''}</td>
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
            <td style="white-space: nowrap">No. Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan penggantian dosen pembimbing skripsi saya yang berjudul ${fillVar(vars, 'judul_skripsi', '... (Judul Skripsi)')}. Dosen pembimbing saya saat ini adalah ${fillVar(vars, 'dosen_pembimbing_lama', '... (Dosen Pembimbing Saat Ini)')}, dan saya mengusulkan ${fillVar(vars, 'dosen_pembimbing_usulan', '... (Dosen Pembimbing yang Diusulkan)')} sebagai dosen pembimbing pengganti.
    </p>
    <p style="text-align: justify; ">
      Adapun alasan permohonan ini adalah ${fillVar(vars, 'alasan', '... (Alasan Penggantian)')}. Permohonan ini saya ajukan semata-mata agar proses penyusunan skripsi dapat berjalan lancar, tanpa mengurangi rasa hormat saya kepada dosen pembimbing sebelumnya.
    </p>
    <p style="text-align: justify; ">
      Saya bersedia mengikuti keputusan serta ketentuan program studi terkait penetapan dosen pembimbing. Demikian surat permohonan ini saya sampaikan. Atas perhatian dan kebijaksanaan Bapak/Ibu, saya ucapkan terima kasih.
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
              <br>
              <span style="white-space: nowrap">NIM. ${account?.educationNumber ?? ''}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
