import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPemberitahuanPembatalanAcaraVariables = [
  LetterVariable(
      key: 'penerima',
      label: 'Penerima Surat',
      hint: 'mis. Bapak/Ibu/Saudara/i Tamu Undangan'),
  LetterVariable(key: 'nama_acara', label: 'Nama Acara'),
  LetterVariable(
      key: 'jadwal_semula',
      label: 'Jadwal Semula',
      type: LetterVariableType.dateWithDay),
  LetterVariable(key: 'tempat', label: 'Tempat Acara'),
  LetterVariable(
      key: 'status_acara',
      label: 'Status Acara',
      type: LetterVariableType.choice,
      options: ['dibatalkan', 'ditunda']),
  LetterVariable(
      key: 'alasan', label: 'Alasan', type: LetterVariableType.multiline),
  LetterVariable(
      key: 'informasi_lanjutan',
      label: 'Informasi Lanjutan',
      type: LetterVariableType.multiline,
      hint: 'mis. jadwal pengganti akan diinformasikan kemudian'),
];

String suratPemberitahuanPembatalanAcara(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Pemberitahuan Pembatalan/Penundaan Acara</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'penerima', '... (Penerima Surat)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Sehubungan dengan rencana penyelenggaraan acara ${fillVar(vars, 'nama_acara', '... (Nama Acara)')} yang sedianya akan dilaksanakan pada:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Hari/Tanggal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jadwal_semula', '... (Jadwal Semula)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tempat', '... (Tempat Acara)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan berat hati kami memberitahukan bahwa acara tersebut ${fillVar(vars, 'status_acara', '... (Dibatalkan/Ditunda)')}, dikarenakan ${fillVar(vars, 'alasan', '... (Alasan)')}.
    </p>
    <p style="text-align: justify; ">
      ${fillVar(vars, 'informasi_lanjutan', '... (Informasi Lanjutan)')}. Untuk informasi lebih lanjut, Bapak/Ibu/Saudara/i dapat menghubungi saya melalui nomor ${account?.telephone ?? ''}.
    </p>
    <p style="text-align: justify; ">
      Kami mohon maaf yang sebesar-besarnya atas ketidaknyamanan yang ditimbulkan. Demikian pemberitahuan ini kami sampaikan. Atas perhatian dan pengertian Bapak/Ibu/Saudara/i, kami ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Hormat kami,</span>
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
              <span style="white-space: nowrap">${account?.name ?? ''}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
