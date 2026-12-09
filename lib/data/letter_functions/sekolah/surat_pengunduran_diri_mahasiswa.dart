import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPengunduranDiriMahasiswaVariables = [
  LetterVariable(
      key: 'nama_pimpinan',
      label: 'Nama Rektor/Dekan',
      hint: 'mis. Dekan Fakultas Teknik'),
  LetterVariable(
      key: 'semester', label: 'Semester', type: LetterVariableType.number),
  LetterVariable(
      key: 'angkatan',
      label: 'Tahun Angkatan',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'tanggal_berlaku',
      label: 'Tanggal Berlaku Pengunduran Diri',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Pengunduran Diri',
      type: LetterVariableType.multiline,
      hint: 'mis. Diterima di Perguruan Tinggi Lain/Kendala Biaya/Bekerja'),
];

String suratPengunduranDiriMahasiswa(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Pengunduran Diri sebagai Mahasiswa</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pimpinan', '... (Nama Rektor/Dekan)')}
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
            <td style="white-space: nowrap">Angkatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'angkatan', '... (Tahun Angkatan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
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
      Dengan ini mengajukan permohonan pengunduran diri sebagai mahasiswa ${account?.educationInstitution ?? ''} terhitung sejak tanggal ${fillVar(vars, 'tanggal_berlaku', '... (Tanggal Berlaku Pengunduran Diri)')}. Keputusan ini saya ambil dengan penuh kesadaran dan tanpa paksaan dari pihak mana pun.
    </p>
    <p style="text-align: justify; ">
      Adapun alasan pengunduran diri saya adalah ${fillVar(vars, 'alasan', '... (Alasan Pengunduran Diri)')}.
    </p>
    <p style="text-align: justify; ">
      Saya bersedia menyelesaikan seluruh kewajiban administrasi dan keuangan yang masih tertunggak, mengembalikan Kartu Tanda Mahasiswa serta barang inventaris kampus yang saya pinjam, dan mengikuti seluruh prosedur pengunduran diri yang berlaku. Bersama surat ini saya lampirkan surat persetujuan orang tua/wali dan bukti bebas tanggungan perpustakaan.
    </p>
    <p style="text-align: justify; ">
      Saya mengucapkan terima kasih atas kesempatan menimba ilmu yang telah diberikan selama ini. Demikian surat permohonan ini saya sampaikan. Atas perhatian dan kebijaksanaan Bapak/Ibu, saya ucapkan terima kasih.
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
