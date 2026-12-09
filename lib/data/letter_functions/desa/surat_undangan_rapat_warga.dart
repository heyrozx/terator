import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratUndanganRapatWargaVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'rt_rw', label: 'RT/RW', hint: 'mis. RT 05 / RW 01'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari/Tanggal Rapat',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu', label: 'Waktu', hint: 'mis. 19.30 WIB s.d. selesai'),
  LetterVariable(
      key: 'tempat', label: 'Tempat', hint: 'mis. Balai Warga RT 05'),
  LetterVariable(
      key: 'acara',
      label: 'Acara/Agenda Rapat',
      type: LetterVariableType.multiline,
      hint: 'mis. persiapan peringatan HUT RI dan iuran keamanan'),
  LetterVariable(
      key: 'jabatan', label: 'Jabatan Pengundang', hint: 'mis. Ketua RT 05'),
];

String suratUndanganRapatWarga(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nomor</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_surat', '... (Nomor Surat)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Lampiran</td>
            <td>:&nbsp</td>
            <td style="width: 100%">-</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Perihal</td>
            <td>:&nbsp</td>
            <td style="width: 100%"><b>Undangan Rapat Warga</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Bapak/Ibu Warga ${fillVar(vars, 'rt_rw', '... (RT/RW)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Dalam rangka mempererat kebersamaan dan membahas kepentingan bersama di lingkungan kita, dengan ini kami mengundang Bapak/Ibu untuk hadir dalam rapat warga yang akan dilaksanakan pada:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Hari/Tanggal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hari_tanggal', '... (Hari/Tanggal Rapat)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Waktu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'waktu', '... (Waktu)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tempat', '... (Tempat)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Acara</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'acara', '... (Acara/Agenda Rapat)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Mengingat pentingnya hal yang akan dibahas, kami sangat mengharapkan kehadiran Bapak/Ibu tepat pada waktunya. Apabila berhalangan hadir, mohon dapat diwakilkan oleh anggota keluarga.
    </p>
    <p style="text-align: justify; ">
      Demikian undangan ini kami sampaikan. Atas perhatian dan kehadiran Bapak/Ibu, kami ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Hormat kami,</span>
            <br>
            <span style="white-space: nowrap">${fillVar(vars, 'jabatan', '... (Jabatan Pengundang)')}</span>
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
