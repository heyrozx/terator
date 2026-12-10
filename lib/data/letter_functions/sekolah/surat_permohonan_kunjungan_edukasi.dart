import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanKunjunganEdukasiVariables = [
  LetterVariable(
      key: 'nama_pimpinan_instansi', label: 'Nama Pimpinan Instansi'),
  LetterVariable(
      key: 'nama_instansi',
      label: 'Nama Instansi Tujuan',
      hint: 'mis. PT Sumber Makmur/Museum Nasional'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari, Tanggal',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu', label: 'Waktu', hint: 'mis. Pukul 09.00 - 12.00 WIB'),
  LetterVariable(
      key: 'jumlah_siswa',
      label: 'Jumlah Siswa',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'jumlah_pendamping',
      label: 'Jumlah Guru Pendamping',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'tujuan_kunjungan',
      label: 'Tujuan Kunjungan',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nama_kepala_sekolah', label: 'Nama Kepala Sekolah'),
];

String suratPermohonanKunjunganEdukasi(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Kunjungan Edukasi</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pimpinan_instansi', '... (Nama Pimpinan Instansi)')}
      <br>
      ${fillVar(vars, 'nama_instansi', '... (Nama Instansi Tujuan)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan hormat,</p>
    <p style="text-align: justify; ">
      Dalam rangka menambah wawasan dan pengalaman belajar siswa di luar kelas, ${account?.educationInstitution ?? ''} bermaksud mengadakan kunjungan edukasi ke ${fillVar(vars, 'nama_instansi', '... (Nama Instansi Tujuan)')}. Kunjungan ini bertujuan untuk ${fillVar(vars, 'tujuan_kunjungan', '... (Tujuan Kunjungan)')}.
    </p>
    <p style="text-align: justify; ">
      Adapun rencana kunjungan tersebut adalah sebagai berikut:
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
            <td style="white-space: nowrap">Jumlah Siswa</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_siswa', '... (Jumlah)')} orang</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Guru Pendamping</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_pendamping', '... (Jumlah)')} orang</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Narahubung</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.name ?? ''} (${account?.telephone ?? ''})</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, kami memohon kesediaan Bapak/Ibu untuk menerima kunjungan rombongan kami. Kami akan mematuhi seluruh ketentuan dan tata tertib yang berlaku di instansi Bapak/Ibu selama kunjungan berlangsung.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini kami sampaikan. Atas perhatian dan kerja sama Bapak/Ibu, kami ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Mengetahui,<br>Kepala Sekolah,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Ketua Panitia,</span>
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
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_kepala_sekolah', '... (Nama Kepala Sekolah)')} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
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
