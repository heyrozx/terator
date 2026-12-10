import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratMandatPerwakilanVariables = [
  LetterVariable(
      key: 'nomor_surat',
      label: 'Nomor Surat',
      hint: 'mis. 015/KT-BB/XII/2026'),
  LetterVariable(key: 'nama_organisasi', label: 'Nama Organisasi/Lembaga'),
  LetterVariable(key: 'nama_penerima', label: 'Nama Penerima Mandat'),
  LetterVariable(
      key: 'jabatan_penerima',
      label: 'Jabatan Penerima Mandat',
      hint: 'mis. Sekretaris / Anggota'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      type: LetterVariableType.multiline,
      hint: 'mis. menghadiri Musyawarah Daerah dan memberikan suara'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari/Tanggal',
      type: LetterVariableType.dateWithDay),
  LetterVariable(key: 'tempat', label: 'Tempat'),
];

String suratMandatPerwakilan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT MANDAT</b>
      <br>
      Nomor: ${fillVar(vars, 'nomor_surat', '... (Nomor Surat)')}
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
            <td style="white-space: nowrap">Jabatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.position ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Organisasi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_organisasi', '... (Nama Organisasi/Lembaga)')}</td>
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
      Dengan ini memberikan mandat kepada:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_penerima', '... (Nama Penerima Mandat)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jabatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jabatan_penerima', '... (Jabatan Penerima Mandat)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Untuk mewakili ${fillVar(vars, 'nama_organisasi', '... (Nama Organisasi/Lembaga)')} dalam rangka ${fillVar(vars, 'keperluan', '... (Keperluan)')}, yang dilaksanakan pada:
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
            <td style="white-space: nowrap">Tempat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tempat', '... (Tempat)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Penerima mandat wajib melaksanakan mandat ini dengan penuh tanggung jawab dan melaporkan hasilnya kepada pemberi mandat.
    </p>
    <p style="text-align: justify; ">
      Demikian surat mandat ini dibuat untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <br>
            <span style="white-space: nowrap">Penerima Mandat,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Pemberi Mandat,</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            ${img == null ? '<br><br><br><br><br>' : ''}
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? ''}
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${fillVar(vars, 'nama_penerima', '... (Nama Penerima Mandat)')}</span>
            </p>
          </td>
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
