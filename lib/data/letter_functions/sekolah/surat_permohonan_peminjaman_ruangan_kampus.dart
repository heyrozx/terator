import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPeminjamanRuanganKampusVariables = [
  LetterVariable(
      key: 'nama_pejabat',
      label: 'Nama Pejabat yang Dituju',
      hint: 'mis. Kepala Bagian Umum dan Perlengkapan'),
  LetterVariable(
      key: 'organisasi',
      label: 'Nama Organisasi/Kepanitiaan',
      hint: 'mis. Himpunan Mahasiswa Teknik Informatika'),
  LetterVariable(
      key: 'jabatan_organisasi',
      label: 'Jabatan di Organisasi',
      hint: 'mis. Ketua Panitia'),
  LetterVariable(
      key: 'nama_kegiatan',
      label: 'Nama Kegiatan',
      hint: 'mis. Seminar Nasional Teknologi'),
  LetterVariable(
      key: 'nama_ruangan',
      label: 'Ruangan/Fasilitas',
      hint: 'mis. Aula Gedung A Lantai 3'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari, Tanggal',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu', label: 'Waktu', hint: 'mis. Pukul 08.00 - 16.00 WIB'),
  LetterVariable(
      key: 'jumlah_peserta',
      label: 'Perkiraan Jumlah Peserta',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'fasilitas_tambahan',
      label: 'Fasilitas Pendukung',
      hint: 'mis. Proyektor, Sound System, 100 Kursi'),
];

String suratPermohonanPeminjamanRuanganKampus(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Peminjaman Ruangan</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pejabat', '... (Nama Pejabat yang Dituju)')}
      <br>
      ${account?.educationInstitution ?? ''}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan hormat,</p>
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
            <td style="white-space: nowrap">NIM</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationNumber ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Program Studi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationStudyProgram ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Organisasi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'organisasi', '... (Nama Organisasi/Kepanitiaan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jabatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jabatan_organisasi', '... (Jabatan di Organisasi)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Telp</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan akan diselenggarakannya kegiatan ${fillVar(vars, 'nama_kegiatan', '... (Nama Kegiatan)')}, dengan ini kami mengajukan permohonan peminjaman ruangan dan fasilitas kampus dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Ruangan/Fasilitas</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_ruangan', '... (Ruangan/Fasilitas)')}</td>
          </tr>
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
            <td style="white-space: nowrap">Jumlah Peserta</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_peserta', '... (Perkiraan Jumlah Peserta)')} orang</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Fasilitas Pendukung</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'fasilitas_tambahan', '... (Fasilitas Pendukung)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Kami bertanggung jawab penuh untuk menjaga kebersihan, ketertiban, dan keutuhan ruangan beserta fasilitas yang dipinjam, serta bersedia mengganti apabila terjadi kerusakan atau kehilangan selama kegiatan berlangsung. Ruangan akan kami kembalikan dalam keadaan bersih dan rapi setelah kegiatan selesai.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini kami sampaikan. Atas perhatian dan izin yang Bapak/Ibu berikan, kami ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Hormat kami,</span>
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
