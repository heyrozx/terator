import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPemberitahuanIuranWargaVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'rt_rw', label: 'RT/RW', hint: 'mis. RT 05 / RW 01'),
  LetterVariable(
      key: 'jenis_iuran',
      label: 'Jenis Iuran',
      hint: 'mis. Iuran keamanan dan kebersihan'),
  LetterVariable(
      key: 'nominal',
      label: 'Nominal Iuran per KK',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'periode', label: 'Periode Iuran', hint: 'mis. per bulan'),
  LetterVariable(
      key: 'mulai_berlaku', label: 'Mulai Berlaku', hint: 'mis. Januari 2027'),
  LetterVariable(
      key: 'batas_pembayaran',
      label: 'Batas Pembayaran',
      hint: 'mis. tanggal 10 setiap bulan'),
  LetterVariable(
      key: 'cara_pembayaran',
      label: 'Cara Pembayaran',
      type: LetterVariableType.multiline,
      hint: 'mis. Melalui Bendahara RT atau transfer ke rekening ...'),
  LetterVariable(
      key: 'jabatan', label: 'Jabatan Pengirim', hint: 'mis. Ketua RT 05'),
];

String suratPemberitahuanIuranWarga(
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
            <td style="width: 100%"><b>Pemberitahuan Iuran Warga</b></td>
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
      Sesuai dengan hasil musyawarah warga, dengan ini kami memberitahukan ketentuan iuran warga sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Jenis Iuran</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jenis_iuran', '... (Jenis Iuran)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Besaran Iuran</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nominal', 'Rp ... (Nominal Iuran per KK)', prefix: 'Rp ')} per KK, ${fillVar(vars, 'periode', '... (Periode Iuran)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Mulai Berlaku</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'mulai_berlaku', '... (Mulai Berlaku)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Batas Pembayaran</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'batas_pembayaran', '... (Batas Pembayaran)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Cara Pembayaran</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'cara_pembayaran', '... (Cara Pembayaran)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dana iuran yang terkumpul akan digunakan untuk kepentingan bersama warga dan dilaporkan secara terbuka dalam rapat warga. Kami mengharapkan kesadaran Bapak/Ibu untuk membayar iuran tepat waktu.
    </p>
    <p style="text-align: justify; ">
      Demikian pemberitahuan ini kami sampaikan. Atas perhatian dan kerja sama Bapak/Ibu, kami ucapkan terima kasih.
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
