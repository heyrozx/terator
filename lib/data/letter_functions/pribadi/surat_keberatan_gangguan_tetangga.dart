import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKeberatanGangguanTetanggaVariables = [
  LetterVariable(key: 'nama_tetangga', label: 'Nama Tetangga'),
  LetterVariable(
      key: 'alamat_tetangga',
      label: 'Alamat Tetangga',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'uraian_gangguan',
      label: 'Uraian Gangguan',
      type: LetterVariableType.multiline,
      hint: 'mis. suara musik keras hingga lewat tengah malam'),
  LetterVariable(
      key: 'sejak_kapan',
      label: 'Sejak Kapan Terjadi',
      hint: 'mis. dua minggu terakhir'),
  LetterVariable(
      key: 'dampak',
      label: 'Dampak yang Dirasakan',
      type: LetterVariableType.multiline,
      hint: 'mis. anak kami sulit beristirahat'),
  LetterVariable(
      key: 'permintaan',
      label: 'Permintaan kepada Tetangga',
      type: LetterVariableType.multiline,
      hint: 'mis. mengecilkan suara setelah pukul 22.00'),
  LetterVariable(
      key: 'batas_waktu',
      label: 'Batas Waktu Tanggapan',
      type: LetterVariableType.date),
  LetterVariable(key: 'nama_ketua_rt', label: 'Nama Ketua RT'),
];

String suratKeberatanGangguanTetangga(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal: <b>Keberatan atas Gangguan Lingkungan</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Bapak/Ibu ${fillVar(vars, 'nama_tetangga', '... (Nama Tetangga)')}
      <br>
      ${fillVar(vars, 'alamat_tetangga', '... (Alamat Tetangga)')}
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
            <td style="white-space: nowrap">No. Telp</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan surat ini, saya bermaksud menyampaikan keberatan secara baik-baik atas ${fillVar(vars, 'uraian_gangguan', '... (Uraian Gangguan)')} yang terjadi sejak ${fillVar(vars, 'sejak_kapan', '... (Sejak Kapan Terjadi)')}. Hal tersebut cukup mengganggu kenyamanan keluarga kami, antara lain ${fillVar(vars, 'dampak', '... (Dampak yang Dirasakan)')}.
    </p>
    <p style="text-align: justify; ">
      Untuk menjaga kerukunan bertetangga, saya memohon kesediaan Bapak/Ibu untuk ${fillVar(vars, 'permintaan', '... (Permintaan kepada Tetangga)')}. Saya berharap hal ini dapat ditindaklanjuti atau dibicarakan bersama paling lambat tanggal ${fillVar(vars, 'batas_waktu', '... (Batas Waktu Tanggapan)')}. Apabila belum ada penyelesaian, dengan berat hati saya akan meminta bantuan pengurus RT setempat untuk memediasi.
    </p>
    <p style="text-align: justify; ">
      Demikian surat ini saya sampaikan dengan itikad baik. Atas pengertian dan kerja sama Bapak/Ibu, saya ucapkan terima kasih.
    </p>
    <p><br></p>
    <table border="0" style="width:100%">
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Mengetahui,</span>
            <br>
            <span style="white-space: nowrap">Ketua RT,</span>
            <br><br><br><br><br>
            <p>
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_ketua_rt', '... (Nama Ketua RT)')} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">&nbsp;</span>
            <br>
            <span style="white-space: nowrap">Hormat saya,</span>
            <br>
            ${img ?? '<br><br><br><br><br>'}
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
