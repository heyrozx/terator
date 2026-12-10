import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanUjianSkripsiVariables = [
  LetterVariable(key: 'nama_kaprodi', label: 'Nama Ketua Program Studi'),
  LetterVariable(key: 'judul_skripsi', label: 'Judul Skripsi'),
  LetterVariable(key: 'nama_dosen_pembimbing', label: 'Nama Dosen Pembimbing'),
  LetterVariable(
      key: 'jumlah_sks',
      label: 'Jumlah SKS yang Telah Ditempuh',
      type: LetterVariableType.number),
  LetterVariable(key: 'ipk', label: 'IPK', hint: 'mis. 3,45'),
];

String suratPermohonanUjianSkripsi(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Ujian Sidang Skripsi</b>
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
            <td style="white-space: nowrap">Jumlah SKS</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_sks', '... (Jumlah SKS)')} SKS</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">IPK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'ipk', '... (IPK)')}</td>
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
      Dengan ini mengajukan permohonan untuk mengikuti ujian sidang skripsi dengan judul ${fillVar(vars, 'judul_skripsi', '... (Judul Skripsi)')} di bawah bimbingan ${fillVar(vars, 'nama_dosen_pembimbing', '... (Nama Dosen Pembimbing)')}. Naskah skripsi tersebut telah selesai disusun dan telah mendapat persetujuan dosen pembimbing untuk diujikan.
    </p>
    <p style="text-align: justify; ">
      Sebagai kelengkapan, bersama surat ini saya lampirkan:
    </p>
    <ul>
      <li>Naskah skripsi yang telah disetujui dosen pembimbing;</li>
      <li>Transkrip nilai sementara;</li>
      <li>Kartu bimbingan skripsi;</li>
      <li>Bukti pelunasan biaya kuliah semester berjalan.</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan kebijaksanaan Bapak/Ibu, saya ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Menyetujui,<br>Dosen Pembimbing,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Pemohon,</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            ${img == null ? '<br><br><br><br><br>' : ''}
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? ''}
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_dosen_pembimbing', '... (Nama Dosen Pembimbing)')} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">( ${account?.name ?? ''} )</span><br>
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
