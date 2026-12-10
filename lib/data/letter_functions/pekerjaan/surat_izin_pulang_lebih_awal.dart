import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratIzinPulangLebihAwalVariables = [
  LetterVariable(key: 'nama_atasan', label: 'Nama Atasan Langsung'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari/Tanggal',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'jam_pulang', label: 'Jam Pulang', hint: 'mis. 13.00 WIB'),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan',
      type: LetterVariableType.multiline,
      hint: 'mis. Mengantar orang tua berobat ke rumah sakit'),
];

String suratIzinPulangLebihAwal(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Izin Pulang Lebih Awal</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_atasan', '... (Nama Atasan Langsung)')}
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
      Dengan ini mengajukan permohonan izin untuk pulang lebih awal dari jam kerja yang telah ditetapkan pada hari ${fillVar(vars, 'hari_tanggal', '... (Hari/Tanggal)')}, yaitu pada pukul ${fillVar(vars, 'jam_pulang', '... (Jam Pulang)')}, dikarenakan ${fillVar(vars, 'alasan', '... (Alasan)')}.
    </p>
    <p style="text-align: justify; ">
      Pekerjaan yang menjadi tanggung jawab saya pada hari tersebut akan saya selesaikan sebelum meninggalkan kantor atau saya koordinasikan dengan rekan kerja, sehingga tidak mengganggu kelancaran pekerjaan. Saya juga bersedia menerima ketentuan perusahaan yang berlaku terkait izin ini.
    </p>
    <p style="text-align: justify; ">
      Demikian surat izin ini saya sampaikan. Atas perhatian dan izin yang Bapak/Ibu berikan, saya ucapkan terima kasih.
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
