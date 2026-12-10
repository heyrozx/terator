import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPindahKelasVariables = [
  LetterVariable(key: 'nama_kepala_sekolah', label: 'Nama Kepala Sekolah'),
  LetterVariable(
      key: 'kelas_tujuan', label: 'Kelas Tujuan', hint: 'mis. XI IPA 2'),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Pindah Kelas',
      type: LetterVariableType.multiline,
      hint: 'mis. Kesesuaian minat dengan jurusan/jadwal kegiatan'),
];

String suratPermohonanPindahKelas(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Pindah Kelas</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_kepala_sekolah', '... (Nama Kepala Sekolah)')}
      <br>
      Kepala ${account?.educationInstitution ?? ''}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan hormat,</p>
    <p style="text-align: justify; ">
      Saya yang bertanda tangan di bawah ini selaku orang tua/wali dari siswa:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama Siswa</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.name ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIS</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationNumber ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Kelas Saat Ini</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationClass ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nama Orang Tua/Wali</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.parentName ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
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
      Dengan ini mengajukan permohonan agar anak kami dapat dipindahkan dari kelas ${account?.educationClass ?? ''} ke kelas ${fillVar(vars, 'kelas_tujuan', '... (Kelas Tujuan)')}. Adapun alasan permohonan ini adalah ${fillVar(vars, 'alasan', '... (Alasan Pindah Kelas)')}.
    </p>
    <p style="text-align: justify; ">
      Kami memahami bahwa keputusan pemindahan kelas sepenuhnya menjadi kewenangan pihak sekolah dengan mempertimbangkan daya tampung kelas dan ketentuan yang berlaku. Kami juga bersedia membimbing anak kami agar dapat menyesuaikan diri di kelas yang baru.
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
            <span style="white-space: nowrap">Orang Tua/Wali Siswa,</span>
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
              <span style="white-space: nowrap">( ${account?.parentName ?? ''} )</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
