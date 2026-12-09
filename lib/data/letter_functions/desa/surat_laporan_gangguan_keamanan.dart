import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratLaporanGangguanKeamananVariables = [
  LetterVariable(
      key: 'nama_penerima',
      label: 'Nama Penerima',
      hint: 'mis. Ketua RT 03 / RW 08'),
  LetterVariable(
      key: 'jenis_gangguan',
      label: 'Jenis Gangguan',
      hint: 'mis. pencurian / keributan / balap liar'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari/Tanggal Kejadian',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu_kejadian', label: 'Waktu Kejadian', hint: 'mis. 02.00 WIB'),
  LetterVariable(
      key: 'lokasi_kejadian',
      label: 'Lokasi Kejadian',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'kronologi',
      label: 'Kronologi Kejadian',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'kerugian',
      label: 'Kerugian/Dampak',
      type: LetterVariableType.multiline,
      hint: 'mis. 1 unit sepeda motor hilang'),
];

String suratLaporanGangguanKeamanan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_penerima', '... (Nama Penerima)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Laporan Gangguan Keamanan Lingkungan</b></p>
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
      Dengan ini melaporkan telah terjadi gangguan keamanan dan ketertiban di lingkungan kita dengan keterangan sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Jenis Gangguan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jenis_gangguan', '... (Jenis Gangguan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Hari/Tanggal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hari_tanggal', '... (Hari/Tanggal Kejadian)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Waktu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'waktu_kejadian', '... (Waktu Kejadian)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Lokasi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'lokasi_kejadian', '... (Lokasi Kejadian)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Kerugian/Dampak</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'kerugian', '... (Kerugian/Dampak)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adapun kronologi kejadian tersebut adalah sebagai berikut: ${fillVar(vars, 'kronologi', '... (Kronologi Kejadian)')}
    </p>
    <p style="text-align: justify; ">
      Mengingat kejadian ini meresahkan warga, saya mohon agar pengurus lingkungan dapat menindaklanjuti laporan ini, antara lain dengan meningkatkan kegiatan ronda/siskamling, berkoordinasi dengan Bhabinkamtibmas, serta mengambil langkah pencegahan lain yang diperlukan. Saya bersedia memberikan keterangan tambahan apabila dibutuhkan.
    </p>
    <p style="text-align: justify; ">
      Demikian laporan ini saya buat dengan sebenar-benarnya. Atas perhatian dan tindak lanjutnya, saya ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Hormat saya,</span>
            <br>
            <span style="white-space: nowrap">Pelapor</span>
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
