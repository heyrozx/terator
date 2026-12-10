import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanKesediaanMenjadiWaliAnakVariables = [
  LetterVariable(key: 'nik', label: 'NIK Wali'),
  LetterVariable(key: 'pekerjaan', label: 'Pekerjaan Wali'),
  LetterVariable(key: 'nama_anak', label: 'Nama Anak'),
  LetterVariable(key: 'tempat_tgl_lahir_anak', label: 'Tempat/Tgl. Lahir Anak'),
  LetterVariable(
      key: 'hubungan',
      label: 'Hubungan Wali dengan Anak',
      hint: 'mis. Paman/Kakek/Kakak Kandung'),
  LetterVariable(key: 'nama_orang_tua_anak', label: 'Nama Orang Tua Anak'),
  LetterVariable(
      key: 'alasan_perwalian',
      label: 'Alasan Perwalian',
      type: LetterVariableType.multiline,
      hint: 'mis. kedua orang tua telah meninggal dunia'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      hint: 'mis. pendaftaran sekolah/pembukaan rekening'),
];

String suratPernyataanKesediaanMenjadiWaliAnak(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN KESEDIAAN MENJADI WALI ANAK</b>
    </p>
    <p><br></p>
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
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK Wali)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan', '... (Pekerjaan Wali)')}</td>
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
      Dengan ini menyatakan bersedia menjadi wali dari anak:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_anak', '... (Nama Anak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tempat_tgl_lahir_anak', '... (Tempat/Tgl. Lahir Anak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nama Orang Tua</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_orang_tua_anak', '... (Nama Orang Tua Anak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Hubungan dengan Wali</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan', '... (Hubungan Wali dengan Anak)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Perwalian ini saya lakukan karena ${fillVar(vars, 'alasan_perwalian', '... (Alasan Perwalian)')}. Sebagai wali, saya bersedia merawat, mengasuh, membiayai kebutuhan hidup dan pendidikan, serta bertanggung jawab atas segala urusan anak tersebut hingga ia dewasa atau sampai ditentukan lain oleh pihak yang berwenang.
    </p>
    <p style="text-align: justify; ">
      Surat pernyataan ini saya buat untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan)')}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini saya buat dengan sebenar-benarnya, dalam keadaan sadar dan tanpa paksaan dari pihak manapun.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Yang menyatakan,</span>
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
