import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanNarasumberKegiatanVariables = [
  LetterVariable(
      key: 'nama_narasumber',
      label: 'Nama Narasumber',
      hint: 'mis. Bapak Dr. Ahmad Fauzi, M.Pd.'),
  LetterVariable(
      key: 'nama_organisasi',
      label: 'Nama Organisasi/Panitia',
      hint: 'mis. Karang Taruna Bina Bakti'),
  LetterVariable(
      key: 'nama_kegiatan',
      label: 'Nama Kegiatan',
      hint: 'mis. Seminar Kewirausahaan Pemuda'),
  LetterVariable(
      key: 'tema_materi',
      label: 'Tema/Materi',
      type: LetterVariableType.multiline,
      hint: 'mis. Memulai Usaha dengan Modal Kecil'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari/Tanggal',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu', label: 'Waktu', hint: 'mis. 09.00 s.d. 12.00 WIB'),
  LetterVariable(
      key: 'tempat', label: 'Tempat', hint: 'mis. Aula Balai Desa Sukamaju'),
];

String suratPermohonanNarasumberKegiatan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Permohonan Menjadi Narasumber</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_narasumber', '... (Nama Narasumber)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Sehubungan dengan akan diselenggarakannya kegiatan ${fillVar(vars, 'nama_kegiatan', '... (Nama Kegiatan)')} oleh ${fillVar(vars, 'nama_organisasi', '... (Nama Organisasi/Panitia)')}, kami bermaksud memohon kesediaan Bapak/Ibu untuk menjadi narasumber dan menyampaikan materi dengan tema ${fillVar(vars, 'tema_materi', '... (Tema/Materi)')}.
    </p>
    <p style="text-align: justify; ">
      Kegiatan tersebut akan dilaksanakan pada:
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
            <td style="white-space: nowrap">Tempat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tempat', '... (Tempat)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Besar harapan kami Bapak/Ibu berkenan memenuhi permohonan ini. Untuk konfirmasi kesediaan dan koordinasi lebih lanjut, Bapak/Ibu dapat menghubungi kami melalui nomor telepon ${account?.telephone ?? ''} atau email ${account?.email ?? ''}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini kami sampaikan. Atas perhatian dan kesediaan Bapak/Ibu, kami ucapkan terima kasih.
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
              <br>
              <span style="white-space: nowrap">${account?.position ?? ''}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
