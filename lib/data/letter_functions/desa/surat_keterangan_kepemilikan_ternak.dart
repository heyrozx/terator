import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKeteranganKepemilikanTernakVariables = [
  LetterVariable(
      key: 'jabatan_pejabat',
      label: 'Jabatan Pejabat',
      hint: 'mis. Kepala Desa Sumberrejo'),
  LetterVariable(key: 'nama_pejabat', label: 'Nama Pejabat'),
  LetterVariable(key: 'nik', label: 'NIK'),
  LetterVariable(key: 'pekerjaan', label: 'Pekerjaan'),
  LetterVariable(
      key: 'jenis_ternak', label: 'Jenis Ternak', hint: 'mis. Sapi Limosin'),
  LetterVariable(
      key: 'jumlah_ternak',
      label: 'Jumlah Ternak',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'ciri_ternak',
      label: 'Ciri-ciri Ternak',
      type: LetterVariableType.multiline,
      hint: 'mis. jantan, warna cokelat, umur 2 tahun'),
  LetterVariable(
      key: 'asal_ternak',
      label: 'Asal Usul Ternak',
      type: LetterVariableType.choice,
      options: [
        'Hasil Ternak Sendiri',
        'Pembelian',
        'Warisan/Hibah',
        'Bantuan Pemerintah',
      ]),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      hint: 'mis. penjualan dan pengangkutan ternak ke pasar hewan'),
];

String suratKeteranganKepemilikanTernak(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT KETERANGAN KEPEMILIKAN TERNAK</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Yang bertanda tangan di bawah ini ${fillVar(vars, 'jabatan_pejabat', '... (Jabatan Pejabat)')}, menerangkan dengan sebenarnya bahwa:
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
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat / Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan', '... (Pekerjaan)')}</td>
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
      Adalah benar warga kami dan merupakan pemilik sah atas ternak dengan keterangan sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Jenis Ternak</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jenis_ternak', '... (Jenis Ternak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jumlah</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_ternak', '... (Jumlah Ternak)', suffix: ' ekor')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Ciri-ciri</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'ciri_ternak', '... (Ciri-ciri Ternak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Asal Usul</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'asal_ternak', '... (Asal Usul Ternak)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sepanjang pengetahuan kami, ternak tersebut bukan berasal dari hasil kejahatan dan tidak sedang dalam sengketa dengan pihak mana pun. Surat keterangan ini diberikan untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan)')}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat keterangan ini dibuat dengan sebenarnya untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <br>
            <span style="white-space: nowrap">Pemilik Ternak,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">${fillVar(vars, 'jabatan_pejabat', '... (Jabatan Pejabat)')},</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? '<br><br><br><br><br>'}
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            &nbsp;
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${account?.name ?? ''}</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${fillVar(vars, 'nama_pejabat', '... (Nama Pejabat)')}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
