import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratLaporanTamuMenginapVariables = [
  LetterVariable(key: 'nama_ketua_rt', label: 'Nama Ketua RT'),
  LetterVariable(key: 'rt_rw', label: 'RT/RW', hint: 'mis. RT 04 / RW 02'),
  LetterVariable(key: 'nama_tamu', label: 'Nama Tamu'),
  LetterVariable(key: 'nik_tamu', label: 'NIK Tamu'),
  LetterVariable(
      key: 'alamat_asal_tamu',
      label: 'Alamat Asal Tamu',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'hubungan_tamu',
      label: 'Hubungan dengan Tamu',
      hint: 'mis. Saudara Kandung / Teman'),
  LetterVariable(
      key: 'jumlah_tamu',
      label: 'Jumlah Tamu',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'tanggal_datang',
      label: 'Tanggal Kedatangan',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'lama_menginap', label: 'Lama Menginap', hint: 'mis. 3 hari'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan Kunjungan',
      hint: 'mis. menghadiri acara pernikahan keluarga'),
];

String suratLaporanTamuMenginap(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Ketua ${fillVar(vars, 'rt_rw', '... (RT/RW)')}
      <br>
      Bapak/Ibu ${fillVar(vars, 'nama_ketua_rt', '... (Nama Ketua RT)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Laporan Tamu Menginap</b></p>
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
            <td style="white-space: nowrap">No. Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sesuai dengan ketentuan wajib lapor tamu 1x24 jam di lingkungan kita, dengan ini saya melaporkan bahwa di rumah saya terdapat tamu yang menginap dengan keterangan sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama Tamu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_tamu', '... (Nama Tamu)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_tamu', '... (NIK Tamu)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat Asal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_asal_tamu', '... (Alamat Asal Tamu)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Hubungan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan_tamu', '... (Hubungan dengan Tamu)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jumlah Tamu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_tamu', '... (Jumlah Tamu)', suffix: ' orang')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tanggal Kedatangan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_datang', '... (Tanggal Kedatangan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Lama Menginap</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'lama_menginap', '... (Lama Menginap)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Keperluan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'keperluan', '... (Keperluan Kunjungan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Saya bertanggung jawab penuh atas tamu tersebut selama berada di lingkungan RT kita dan akan memastikan tamu mematuhi peraturan serta menjaga ketertiban lingkungan. Bersama surat ini saya lampirkan fotokopi kartu identitas tamu yang bersangkutan.
    </p>
    <p style="text-align: justify; ">
      Demikian laporan ini saya sampaikan. Atas perhatian Bapak/Ibu, saya ucapkan terima kasih.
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
