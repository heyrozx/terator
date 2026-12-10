import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanIzinKegiatanOsisVariables = [
  LetterVariable(key: 'nama_kepala_sekolah', label: 'Nama Kepala Sekolah'),
  LetterVariable(
      key: 'nama_kegiatan',
      label: 'Nama Kegiatan',
      hint: 'mis. Pentas Seni/Class Meeting/Latihan Dasar Kepemimpinan'),
  LetterVariable(
      key: 'tujuan_kegiatan',
      label: 'Tujuan Kegiatan',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari, Tanggal',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu', label: 'Waktu', hint: 'mis. Pukul 08.00 - 14.00 WIB'),
  LetterVariable(key: 'tempat', label: 'Tempat', hint: 'mis. Aula Sekolah'),
  LetterVariable(
      key: 'peserta',
      label: 'Peserta',
      hint: 'mis. Seluruh siswa kelas X dan XI'),
  LetterVariable(key: 'nama_pembina_osis', label: 'Nama Pembina OSIS'),
];

String suratPermohonanIzinKegiatanOsis(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Izin Kegiatan</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_kepala_sekolah', '... (Nama Kepala Sekolah)')}
      <br>
      Kepala ${account?.educationInstitution ?? ''}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan hormat,</p>
    <p style="text-align: justify; ">
      Sehubungan dengan program kerja Organisasi Siswa Intra Sekolah (OSIS) ${account?.educationInstitution ?? ''}, kami bermaksud menyelenggarakan kegiatan ${fillVar(vars, 'nama_kegiatan', '... (Nama Kegiatan)')} yang bertujuan untuk ${fillVar(vars, 'tujuan_kegiatan', '... (Tujuan Kegiatan)')}.
    </p>
    <p style="text-align: justify; ">
      Adapun kegiatan tersebut akan dilaksanakan pada:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Hari/Tanggal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hari_tanggal', '... (Hari, Tanggal)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Waktu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'waktu', '... (Waktu)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tempat', '... (Tempat)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Peserta</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'peserta', '... (Peserta)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, kami memohon izin dan dukungan Bapak/Ibu agar kegiatan ini dapat terlaksana dengan baik. Kami akan melaksanakan kegiatan dengan tertib, di bawah pengawasan pembina OSIS, dan menyampaikan laporan kegiatan setelah acara selesai.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini kami sampaikan. Atas perhatian dan izin yang Bapak/Ibu berikan, kami ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Mengetahui,<br>Pembina OSIS,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Ketua OSIS,</span>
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
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_pembina_osis', '... (Nama Pembina OSIS)')} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">( ${account?.name ?? ''} )</span><br>
              <span style="white-space: nowrap">NIS. ${account?.educationNumber ?? ''}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
