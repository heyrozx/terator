import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPenyuluhanKesehatanVariables = [
  LetterVariable(
      key: 'nama_puskesmas', label: 'Nama Puskesmas/Instansi Kesehatan'),
  LetterVariable(
      key: 'nama_organisasi',
      label: 'Nama Organisasi/Kelompok',
      hint: 'mis. Karang Taruna RW 05 / PKK Desa Sukamaju'),
  LetterVariable(key: 'jabatan', label: 'Jabatan Pemohon', hint: 'mis. Ketua'),
  LetterVariable(
      key: 'tema_penyuluhan',
      label: 'Tema Penyuluhan',
      hint: 'mis. Pencegahan Demam Berdarah'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari, Tanggal',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu', label: 'Waktu', hint: 'mis. 09.00 WIB - selesai'),
  LetterVariable(
      key: 'tempat', label: 'Tempat', type: LetterVariableType.multiline),
  LetterVariable(
      key: 'jumlah_peserta',
      label: 'Perkiraan Jumlah Peserta',
      type: LetterVariableType.number),
];

String suratPermohonanPenyuluhanKesehatan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Kepala Puskesmas/Instansi Kesehatan
      <br>
      ${fillVar(vars, 'nama_puskesmas', '... (Nama Puskesmas/Instansi Kesehatan)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Dengan Hormat,
    </p>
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
            <td style="white-space: nowrap">Jabatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jabatan', '... (Jabatan Pemohon)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Organisasi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_organisasi', '... (Nama Organisasi/Kelompok)')}</td>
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
      Dalam rangka meningkatkan pengetahuan dan kesadaran masyarakat tentang kesehatan, kami bermaksud mengadakan kegiatan penyuluhan kesehatan dengan tema ${fillVar(vars, 'tema_penyuluhan', '... (Tema Penyuluhan)')}. Sehubungan dengan hal tersebut, kami mohon kesediaan Bapak/Ibu untuk mengirimkan tenaga kesehatan sebagai narasumber pada kegiatan yang akan dilaksanakan pada:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Hari, Tanggal</td>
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
            <td style="white-space: nowrap">Jumlah Peserta</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_peserta', '... (Perkiraan Jumlah Peserta)')} orang</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Besar harapan kami agar permohonan ini dapat dikabulkan. Demikian surat permohonan ini kami sampaikan. Atas perhatian dan kerja sama Bapak/Ibu, kami ucapkan terima kasih.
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
