import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanPulangAtasPermintaanSendiriVariables =
    [
  LetterVariable(
      key: 'hubungan_dengan_pasien',
      label: 'Hubungan dengan Pasien',
      hint: 'mis. Pasien sendiri / Suami / Anak kandung'),
  LetterVariable(key: 'nama_pasien', label: 'Nama Pasien'),
  LetterVariable(
      key: 'umur_pasien',
      label: 'Umur Pasien (Tahun)',
      type: LetterVariableType.number),
  LetterVariable(key: 'nomor_rekam_medis', label: 'Nomor Rekam Medis'),
  LetterVariable(
      key: 'ruang_perawatan',
      label: 'Ruang Perawatan',
      hint: 'mis. Melati 2 Kamar 205'),
  LetterVariable(key: 'nama_rumah_sakit', label: 'Nama Rumah Sakit'),
  LetterVariable(
      key: 'tanggal_masuk',
      label: 'Tanggal Masuk',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Pulang',
      type: LetterVariableType.multiline,
      hint: 'mis. Ingin melanjutkan perawatan di rumah'),
];

String suratPernyataanPulangAtasPermintaanSendiri(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN PULANG ATAS PERMINTAAN SENDIRI</b>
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
            <td style="white-space: nowrap">Tempat / Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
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
          <tr>
            <td style="white-space: nowrap">Hubungan dengan Pasien</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan_dengan_pasien', '... (Hubungan dengan Pasien)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selaku pasien/penanggung jawab dari pasien:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama Pasien</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_pasien', '... (Nama Pasien)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Umur</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'umur_pasien', '... (Umur Pasien (Tahun))')} tahun</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Rekam Medis</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_rekam_medis', '... (Nomor Rekam Medis)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Ruang Perawatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'ruang_perawatan', '... (Ruang Perawatan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      yang dirawat di ${fillVar(vars, 'nama_rumah_sakit', '... (Nama Rumah Sakit)')} sejak tanggal ${fillVar(vars, 'tanggal_masuk', '... (Tanggal Masuk)')}, dengan ini menyatakan atas kesadaran dan kemauan sendiri meminta pasien untuk pulang sebelum diizinkan oleh dokter yang merawat, dengan alasan ${fillVar(vars, 'alasan', '... (Alasan Pulang)')}.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, saya menyatakan bahwa:
    </p>
    <ul>
      <li style="text-align: justify; ">Saya telah mendapatkan penjelasan dari dokter mengenai kondisi pasien serta risiko yang mungkin timbul akibat penghentian perawatan.</li>
      <li style="text-align: justify; ">Segala akibat yang timbul setelah pasien pulang menjadi tanggung jawab saya sepenuhnya, dan saya tidak akan menuntut pihak rumah sakit maupun tenaga kesehatan yang merawat.</li>
      <li style="text-align: justify; ">Saya bersedia menyelesaikan seluruh administrasi dan biaya perawatan sesuai ketentuan rumah sakit.</li>
    </ul>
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
            <span style="white-space: nowrap">Yang membuat pernyataan,</span>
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
