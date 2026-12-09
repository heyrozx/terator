import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanIzinRenovasiRumahVariables = [
  LetterVariable(key: 'nama_ketua_rt', label: 'Nama Ketua RT'),
  LetterVariable(key: 'rt_rw', label: 'RT/RW', hint: 'mis. RT 02 / RW 06'),
  LetterVariable(
      key: 'jenis_pekerjaan',
      label: 'Jenis Pekerjaan Renovasi',
      type: LetterVariableType.multiline,
      hint: 'mis. penambahan lantai dua dan perbaikan atap'),
  LetterVariable(
      key: 'tanggal_mulai',
      label: 'Tanggal Mulai',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_selesai',
      label: 'Perkiraan Tanggal Selesai',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'jam_kerja', label: 'Jam Kerja', hint: 'mis. 08.00 - 17.00 WIB'),
  LetterVariable(
      key: 'jumlah_pekerja',
      label: 'Jumlah Pekerja',
      type: LetterVariableType.number),
];

String suratPermohonanIzinRenovasiRumah(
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
    <p>Perihal: <b>Permohonan Izin Renovasi Rumah</b></p>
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
      Dengan ini mengajukan permohonan izin untuk melakukan renovasi rumah yang beralamat sebagaimana tersebut di atas, dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Jenis Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jenis_pekerjaan', '... (Jenis Pekerjaan Renovasi)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Waktu Pelaksanaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_mulai', '... (Tanggal Mulai)')} s.d. ${fillVar(vars, 'tanggal_selesai', '... (Perkiraan Tanggal Selesai)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jam Kerja</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jam_kerja', '... (Jam Kerja)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jumlah Pekerja</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_pekerja', '... (Jumlah Pekerja)', suffix: ' orang')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selama pelaksanaan renovasi, saya bersedia untuk:
    </p>
    <ul>
      <li>Menjaga kebersihan lingkungan dan tidak menempatkan material bangunan yang menghalangi jalan umum;</li>
      <li>Membatasi kegiatan yang menimbulkan kebisingan di luar jam kerja yang telah disebutkan;</li>
      <li>Melaporkan identitas para pekerja kepada pengurus RT;</li>
      <li>Bertanggung jawab dan mengganti apabila terjadi kerusakan pada fasilitas umum maupun milik tetangga akibat kegiatan renovasi.</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan izin yang diberikan, saya ucapkan terima kasih.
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
