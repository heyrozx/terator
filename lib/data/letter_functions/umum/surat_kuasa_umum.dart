import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKuasaUmumVariables = [
  LetterVariable(key: 'nik_pemberi_kuasa', label: 'NIK Pemberi Kuasa'),
  LetterVariable(
      key: 'pekerjaan_pemberi_kuasa', label: 'Pekerjaan Pemberi Kuasa'),
  LetterVariable(key: 'nama_penerima_kuasa', label: 'Nama Penerima Kuasa'),
  LetterVariable(key: 'nik_penerima_kuasa', label: 'NIK Penerima Kuasa'),
  LetterVariable(
      key: 'pekerjaan_penerima_kuasa', label: 'Pekerjaan Penerima Kuasa'),
  LetterVariable(
      key: 'alamat_penerima_kuasa',
      label: 'Alamat Penerima Kuasa',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'urusan_yang_dikuasakan',
      label: 'Urusan yang Dikuasakan',
      type: LetterVariableType.multiline,
      hint: 'mis. mengurus perpanjangan izin di kantor kecamatan'),
  LetterVariable(
      key: 'tempat_instansi',
      label: 'Tempat/Instansi',
      hint: 'mis. Kantor Kecamatan Cibinong'),
  LetterVariable(
      key: 'berlaku_sampai',
      label: 'Berlaku Sampai',
      type: LetterVariableType.date),
];

String suratKuasaUmum(LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT KUASA</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Yang bertanda tangan di bawah ini:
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
            <td style="width: 100%">${fillVar(vars, 'nik_pemberi_kuasa', '... (NIK Pemberi Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan_pemberi_kuasa', '... (Pekerjaan Pemberi Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>Pemberi Kuasa</b>.
    </p>
    <p style="text-align: justify; ">
      Dengan ini memberikan kuasa kepada:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_penerima_kuasa', '... (Nama Penerima Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_penerima_kuasa', '... (NIK Penerima Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan_penerima_kuasa', '... (Pekerjaan Penerima Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_penerima_kuasa', '... (Alamat Penerima Kuasa)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>Penerima Kuasa</b>.
    </p>
    <p style="text-align: justify; ">
      Untuk dan atas nama Pemberi Kuasa, Penerima Kuasa diberi wewenang untuk ${fillVar(vars, 'urusan_yang_dikuasakan', '... (Urusan yang Dikuasakan)')} di ${fillVar(vars, 'tempat_instansi', '... (Tempat/Instansi)')}, termasuk menandatangani, menyerahkan, dan menerima dokumen yang diperlukan sehubungan dengan urusan tersebut.
    </p>
    <p style="text-align: justify; ">
      Surat kuasa ini berlaku sejak tanggal ditandatangani sampai dengan ${fillVar(vars, 'berlaku_sampai', '... (Berlaku Sampai)')} dan tidak dapat dialihkan kepada pihak lain tanpa persetujuan tertulis dari Pemberi Kuasa.
    </p>
    <p style="text-align: justify; ">
      Demikian surat kuasa ini dibuat dengan sebenar-benarnya untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <p style="text-align: center;">
      ${account?.letterCityWritten ?? ''}, $dateNow2
    </p>
    <table border="0" style="width:100%">
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Penerima Kuasa,</span>
            <br><br><br><br><br>
            <p>
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_penerima_kuasa', '... (Nama Penerima Kuasa)')} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Pemberi Kuasa,</span>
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
