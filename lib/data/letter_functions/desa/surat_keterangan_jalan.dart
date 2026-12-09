import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKeteranganJalanVariables = [
  LetterVariable(
      key: 'alamat_rt_rw',
      label: 'Wilayah RT/RW',
      hint: 'mis. RT 02 / RW 04 Desa Karanganyar'),
  LetterVariable(key: 'nik', label: 'NIK'),
  LetterVariable(key: 'pekerjaan', label: 'Pekerjaan'),
  LetterVariable(
      key: 'alamat_tujuan',
      label: 'Alamat Tujuan',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      hint: 'mis. mengunjungi keluarga / bekerja'),
  LetterVariable(
      key: 'tanggal_berangkat',
      label: 'Tanggal Berangkat',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'lama_perjalanan', label: 'Lama Perjalanan', hint: 'mis. 7 hari'),
  LetterVariable(
      key: 'jumlah_pengikut',
      label: 'Jumlah Pengikut',
      type: LetterVariableType.number),
  LetterVariable(key: 'nama_ketua_rt_rw', label: 'Nama Ketua RT/RW'),
];

String suratKeteranganJalan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT KETERANGAN JALAN</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Yang bertanda tangan di bawah ini Ketua RT/RW ${fillVar(vars, 'alamat_rt_rw', '... (Wilayah RT/RW)')}, menerangkan dengan sebenarnya bahwa:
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
            <td style="white-space: nowrap">Jenis Kelamin</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.gender ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan', '... (Pekerjaan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat Asal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adalah benar warga kami yang akan melakukan perjalanan dengan keterangan sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Alamat Tujuan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_tujuan', '... (Alamat Tujuan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Keperluan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'keperluan', '... (Keperluan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tanggal Berangkat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_berangkat', '... (Tanggal Berangkat)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Lama Perjalanan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'lama_perjalanan', '... (Lama Perjalanan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jumlah Pengikut</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_pengikut', '... (Jumlah Pengikut)', suffix: ' orang')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sepanjang pengetahuan kami, yang bersangkutan berkelakuan baik dan tidak sedang tersangkut perkara pidana. Kami mohon kepada pihak yang berwenang untuk dapat memberikan bantuan dan kelancaran selama perjalanan yang bersangkutan.
    </p>
    <p style="text-align: justify; ">
      Demikian surat keterangan ini dibuat untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <br>
            <span style="white-space: nowrap">Yang Bersangkutan,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Ketua RT/RW,</span>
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
              <span style="white-space: nowrap">${fillVar(vars, 'nama_ketua_rt_rw', '... (Nama Ketua RT/RW)')}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
