import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanPenjaminVariables = [
  LetterVariable(key: 'nik', label: 'NIK Penjamin'),
  LetterVariable(key: 'pekerjaan', label: 'Pekerjaan Penjamin'),
  LetterVariable(key: 'nama_terjamin', label: 'Nama yang Dijamin'),
  LetterVariable(key: 'nik_terjamin', label: 'NIK yang Dijamin'),
  LetterVariable(
      key: 'alamat_terjamin',
      label: 'Alamat yang Dijamin',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'hubungan',
      label: 'Hubungan dengan yang Dijamin',
      hint: 'mis. Orang Tua / Saudara Kandung'),
  LetterVariable(
      key: 'pihak_penerima',
      label: 'Ditujukan Kepada',
      hint: 'mis. PT Maju Jaya / Pemilik Kos Melati'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan Penjaminan',
      type: LetterVariableType.multiline,
      hint: 'mis. bekerja sebagai staf gudang / menyewa kamar kos'),
];

String suratPernyataanPenjamin(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN PENJAMIN</b>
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
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK Penjamin)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan', '... (Pekerjaan Penjamin)')}</td>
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
      Dengan ini menyatakan bersedia menjadi penjamin bagi:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_terjamin', '... (Nama yang Dijamin)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_terjamin', '... (NIK yang Dijamin)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_terjamin', '... (Alamat yang Dijamin)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Hubungan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan', '... (Hubungan dengan yang Dijamin)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dalam rangka ${fillVar(vars, 'keperluan', '... (Keperluan Penjaminan)')} pada ${fillVar(vars, 'pihak_penerima', '... (Ditujukan Kepada)')}.
    </p>
    <p style="text-align: justify; ">
      Saya menjamin bahwa yang bersangkutan berkelakuan baik dan akan mematuhi peraturan yang berlaku. Apabila yang bersangkutan melakukan pelanggaran, menimbulkan kerugian, atau tidak memenuhi kewajibannya, saya bersedia ikut bertanggung jawab dan membantu penyelesaiannya sesuai dengan ketentuan yang berlaku.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini saya buat dengan sebenar-benarnya dalam keadaan sadar dan tanpa paksaan dari pihak manapun, untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <p style="text-align: center;">
      ${account?.letterCityWritten ?? ''}, $dateNow2
    </p>
    <table border="0" style="width:100%">
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Yang dijamin,</span>
            <br><br><br><br><br>
            <p>
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_terjamin', '... (Nama yang Dijamin)')} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Penjamin,</span>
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
