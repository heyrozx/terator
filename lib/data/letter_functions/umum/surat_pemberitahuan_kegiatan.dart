import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPemberitahuanKegiatanVariables = [
  LetterVariable(
      key: 'penerima',
      label: 'Penerima Surat',
      hint: 'mis. Ketua RT 02 / Kapolsek Sukmajaya / Warga RW 05'),
  LetterVariable(
      key: 'nama_kegiatan',
      label: 'Nama Kegiatan',
      hint: 'mis. Syukuran Pernikahan / Lomba 17 Agustus'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari/Tanggal',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu', label: 'Waktu', hint: 'mis. 08.00 WIB s.d. selesai'),
  LetterVariable(
      key: 'tempat', label: 'Tempat', type: LetterVariableType.multiline),
  LetterVariable(
      key: 'keterangan_tambahan',
      label: 'Keterangan Tambahan',
      type: LetterVariableType.multiline,
      hint: 'mis. sebagian jalan akan digunakan untuk tenda'),
];

String suratPemberitahuanKegiatan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Pemberitahuan Kegiatan</b>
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
      Dengan ini memberitahukan bahwa saya akan menyelenggarakan kegiatan ${fillVar(vars, 'nama_kegiatan', '... (Nama Kegiatan)')} yang akan dilaksanakan pada:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Hari/Tanggal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hari_tanggal', '... (Hari/Tanggal)')}</td>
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
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan kegiatan tersebut, perlu kami sampaikan bahwa ${fillVar(vars, 'keterangan_tambahan', '... (Keterangan Tambahan)')}.
    </p>
    <p style="text-align: justify; ">
      Kami akan berupaya agar kegiatan berjalan tertib dan tidak mengganggu kenyamanan lingkungan sekitar. Apabila terdapat hal yang kurang berkenan selama kegiatan berlangsung, kami mohon maaf yang sebesar-besarnya.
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
