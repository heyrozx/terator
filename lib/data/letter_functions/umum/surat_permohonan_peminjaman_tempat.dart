import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPeminjamanTempatVariables = [
  LetterVariable(
      key: 'nama_pengelola',
      label: 'Pengelola Tempat',
      hint: 'mis. Ketua DKM Masjid Al-Ikhlas / Kepala Desa'),
  LetterVariable(
      key: 'nama_tempat',
      label: 'Nama Tempat',
      hint: 'mis. Aula Balai Desa / Lapangan RW 03'),
  LetterVariable(key: 'nama_kegiatan', label: 'Nama Kegiatan'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari/Tanggal',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu', label: 'Waktu', hint: 'mis. 08.00 s.d. 15.00 WIB'),
  LetterVariable(
      key: 'perkiraan_peserta',
      label: 'Perkiraan Peserta',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'fasilitas',
      label: 'Fasilitas yang Dipinjam',
      type: LetterVariableType.multiline,
      hint: 'mis. kursi 100 buah, sound system'),
];

String suratPermohonanPeminjamanTempat(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Permohonan Peminjaman Tempat</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pengelola', '... (Pengelola Tempat)')}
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
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Bermaksud mengajukan permohonan peminjaman ${fillVar(vars, 'nama_tempat', '... (Nama Tempat)')} yang akan digunakan untuk kegiatan ${fillVar(vars, 'nama_kegiatan', '... (Nama Kegiatan)')}, yang akan dilaksanakan pada:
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
            <td style="white-space: nowrap">Waktu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'waktu', '... (Waktu)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Perkiraan Peserta</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'perkiraan_peserta', '... (Perkiraan Peserta)', suffix: ' orang')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Fasilitas</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'fasilitas', '... (Fasilitas yang Dipinjam)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Saya bersedia menjaga kebersihan, ketertiban, dan keamanan tempat beserta fasilitasnya selama kegiatan berlangsung, serta bertanggung jawab mengganti apabila terjadi kerusakan atau kehilangan akibat kelalaian pihak kami. Tempat akan kami kembalikan dalam keadaan bersih dan rapi setelah kegiatan selesai.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan izin yang diberikan, saya ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Pemohon,</span>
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
