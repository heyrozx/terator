import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPemberitahuanBerhalanganHadirVariables = [
  LetterVariable(
      key: 'nama_penyelenggara',
      label: 'Penyelenggara Acara',
      hint: 'mis. Panitia Reuni Akbar SMA Negeri 1'),
  LetterVariable(key: 'nama_acara', label: 'Nama Acara'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari/Tanggal Acara',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Berhalangan',
      type: LetterVariableType.multiline,
      hint: 'mis. ada keperluan keluarga yang tidak dapat ditinggalkan'),
];

String suratPemberitahuanBerhalanganHadir(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Pemberitahuan Berhalangan Hadir</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_penyelenggara', '... (Penyelenggara Acara)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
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
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Terima kasih atas undangan yang telah disampaikan kepada saya untuk menghadiri acara ${fillVar(vars, 'nama_acara', '... (Nama Acara)')} yang akan diselenggarakan pada ${fillVar(vars, 'hari_tanggal', '... (Hari/Tanggal Acara)')}.
    </p>
    <p style="text-align: justify; ">
      Dengan berat hati saya memberitahukan bahwa saya tidak dapat hadir dalam acara tersebut karena ${fillVar(vars, 'alasan', '... (Alasan Berhalangan)')}. Saya mohon maaf atas ketidakhadiran ini dan berharap acara dapat berjalan dengan lancar dan sukses.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pemberitahuan ini saya sampaikan. Atas perhatian dan pengertiannya, saya ucapkan terima kasih.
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
