import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPeminjamanBalaiDesaVariables = [
  LetterVariable(key: 'nama_kepala_desa', label: 'Nama Kepala Desa/Lurah'),
  LetterVariable(key: 'desa_kelurahan', label: 'Desa/Kelurahan'),
  LetterVariable(
      key: 'atas_nama',
      label: 'Bertindak Atas Nama',
      hint: 'mis. Karang Taruna RW 03 / Pribadi'),
  LetterVariable(
      key: 'nama_kegiatan',
      label: 'Nama Kegiatan',
      hint: 'mis. Pelatihan UMKM / Acara syukuran'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari/Tanggal Kegiatan',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu', label: 'Waktu', hint: 'mis. 08.00 s.d. 15.00 WIB'),
  LetterVariable(
      key: 'jumlah_peserta',
      label: 'Perkiraan Jumlah Peserta',
      type: LetterVariableType.number),
];

String suratPermohonanPeminjamanBalaiDesa(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal: <b>Permohonan Peminjaman Balai Desa</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Kepala Desa/Lurah ${fillVar(vars, 'desa_kelurahan', '... (Desa/Kelurahan)')}
      <br>
      ${fillVar(vars, 'nama_kepala_desa', '... (Nama Kepala Desa/Lurah)')}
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
          <tr>
            <td style="white-space: nowrap">Atas Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'atas_nama', '... (Bertindak Atas Nama)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan untuk meminjam Balai Desa ${fillVar(vars, 'desa_kelurahan', '... (Desa/Kelurahan)')} yang akan digunakan untuk kegiatan ${fillVar(vars, 'nama_kegiatan', '... (Nama Kegiatan)')}, yang akan dilaksanakan pada:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Hari/Tanggal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hari_tanggal', '... (Hari/Tanggal Kegiatan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Waktu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'waktu', '... (Waktu)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jumlah Peserta</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_peserta', '... (Perkiraan Jumlah Peserta)', suffix: ' orang')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Kami bersedia menjaga kebersihan, ketertiban, dan keamanan balai desa selama kegiatan berlangsung, serta bertanggung jawab atas kerusakan yang mungkin timbul akibat kegiatan tersebut.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan izin yang Bapak/Ibu berikan, saya ucapkan terima kasih.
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
