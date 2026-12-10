import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPemberitahuanKerjaBaktiVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'rt_rw', label: 'RT/RW', hint: 'mis. RT 05 / RW 01'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari/Tanggal Kerja Bakti',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu', label: 'Waktu', hint: 'mis. 07.00 WIB s.d. selesai'),
  LetterVariable(
      key: 'titik_kumpul', label: 'Titik Kumpul', hint: 'mis. Pos Ronda RT 05'),
  LetterVariable(
      key: 'sasaran',
      label: 'Sasaran Kegiatan',
      type: LetterVariableType.multiline,
      hint: 'mis. Membersihkan selokan dan memangkas rumput di jalan utama'),
  LetterVariable(
      key: 'perlengkapan',
      label: 'Perlengkapan yang Dibawa',
      hint: 'mis. Cangkul, sapu lidi, karung sampah'),
  LetterVariable(
      key: 'jabatan', label: 'Jabatan Pengirim', hint: 'mis. Ketua RT 05'),
];

String suratPemberitahuanKerjaBakti(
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
            <td style="width: 100%"><b>Pemberitahuan Kerja Bakti</b></td>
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
      Dalam rangka menjaga kebersihan, kesehatan, dan kenyamanan lingkungan, dengan ini kami memberitahukan bahwa akan diadakan kerja bakti bersama yang akan dilaksanakan pada:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Hari/Tanggal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hari_tanggal', '... (Hari/Tanggal Kerja Bakti)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Waktu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'waktu', '... (Waktu)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Titik Kumpul</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'titik_kumpul', '... (Titik Kumpul)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Sasaran Kegiatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'sasaran', '... (Sasaran Kegiatan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Setiap kepala keluarga diharapkan mengirimkan sedikitnya satu orang perwakilan dan membawa perlengkapan berupa ${fillVar(vars, 'perlengkapan', '... (Perlengkapan yang Dibawa)')}.
    </p>
    <p style="text-align: justify; ">
      Demikian pemberitahuan ini kami sampaikan. Atas perhatian dan partisipasi Bapak/Ibu, kami ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Hormat kami,</span>
            <br>
            <span style="white-space: nowrap">${fillVar(vars, 'jabatan', '... (Jabatan Pengirim)')}</span>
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
