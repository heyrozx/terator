import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanIzinPemakamanVariables = [
  LetterVariable(
      key: 'penerima',
      label: 'Penerima Surat',
      hint: 'mis. Pengelola TPU Desa Sukamaju'),
  LetterVariable(key: 'nama_almarhum', label: 'Nama Almarhum/Almarhumah'),
  LetterVariable(key: 'nik_almarhum', label: 'NIK Almarhum/Almarhumah'),
  LetterVariable(
      key: 'umur_almarhum',
      label: 'Umur Almarhum/Almarhumah',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'alamat_almarhum',
      label: 'Alamat Almarhum/Almarhumah',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'tanggal_meninggal',
      label: 'Tanggal Meninggal',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'hubungan',
      label: 'Hubungan dengan Almarhum/Almarhumah',
      hint: 'mis. Anak kandung / Suami / Istri'),
  LetterVariable(key: 'nama_tpu', label: 'Nama Tempat Pemakaman'),
  LetterVariable(
      key: 'tanggal_pemakaman',
      label: 'Hari/Tanggal Pemakaman',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu_pemakaman', label: 'Waktu Pemakaman', hint: 'mis. 13.00 WIB'),
];

String suratPermohonanIzinPemakaman(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal: <b>Permohonan Izin Pemakaman</b>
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
          <tr>
            <td style="white-space: nowrap">Hubungan Keluarga</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan', '... (Hubungan dengan Almarhum/Almarhumah)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan izin pemakaman jenazah keluarga kami dengan data sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_almarhum', '... (Nama Almarhum/Almarhumah)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_almarhum', '... (NIK Almarhum/Almarhumah)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Umur</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'umur_almarhum', '... (Umur Almarhum/Almarhumah)', suffix: ' tahun')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_almarhum', '... (Alamat Almarhum/Almarhumah)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Meninggal Dunia</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_meninggal', '... (Tanggal Meninggal)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Jenazah direncanakan dimakamkan di ${fillVar(vars, 'nama_tpu', '... (Nama Tempat Pemakaman)')} pada ${fillVar(vars, 'tanggal_pemakaman', '... (Hari/Tanggal Pemakaman)')} pukul ${fillVar(vars, 'waktu_pemakaman', '... (Waktu Pemakaman)')}. Kami bersedia memenuhi persyaratan administrasi dan ketentuan yang berlaku di tempat pemakaman tersebut.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan bantuan Bapak/Ibu, saya ucapkan terima kasih.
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
