import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanTranskripNilaiVariables = [
  LetterVariable(
      key: 'nama_kepala_bagian_akademik', label: 'Nama Kepala Bagian Akademik'),
  LetterVariable(
      key: 'jenis_transkrip',
      label: 'Jenis Transkrip',
      type: LetterVariableType.choice,
      options: ['Transkrip Nilai Sementara', 'Transkrip Nilai Akhir']),
  LetterVariable(
      key: 'bahasa_transkrip',
      label: 'Bahasa Transkrip',
      type: LetterVariableType.choice,
      options: ['Bahasa Indonesia', 'Bahasa Inggris']),
  LetterVariable(
      key: 'jumlah_rangkap',
      label: 'Jumlah Rangkap',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      type: LetterVariableType.multiline,
      hint: 'mis. Pendaftaran beasiswa/melamar pekerjaan'),
];

String suratPermohonanTranskripNilai(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Transkrip Nilai</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_kepala_bagian_akademik', '... (Nama Kepala Bagian Akademik)')}
      <br>
      Kepala Bagian Akademik ${account?.educationInstitution ?? ''}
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
      Dengan ini mengajukan permohonan penerbitan ${fillVar(vars, 'jenis_transkrip', '... (Jenis Transkrip)')} dalam ${fillVar(vars, 'bahasa_transkrip', '... (Bahasa Transkrip)')} sebanyak ${fillVar(vars, 'jumlah_rangkap', '... (Jumlah)')} rangkap. Transkrip nilai tersebut akan saya pergunakan untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai kelengkapan, bersama surat ini saya lampirkan fotokopi kartu tanda mahasiswa dan bukti pembayaran biaya administrasi sesuai ketentuan yang berlaku.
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
