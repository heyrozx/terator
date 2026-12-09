import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanIzinKontrolKesehatanVariables = [
  LetterVariable(key: 'nama_atasan', label: 'Nama Atasan/Pimpinan'),
  LetterVariable(key: 'nama_instansi', label: 'Nama Perusahaan/Instansi'),
  LetterVariable(
      key: 'hari_tanggal_kontrol',
      label: 'Hari/Tanggal Kontrol',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu', label: 'Waktu', hint: 'mis. 08.00 s.d. 12.00 WIB'),
  LetterVariable(
      key: 'keperluan_kontrol',
      label: 'Keperluan Kontrol',
      hint: 'mis. kontrol pascaoperasi / terapi rutin'),
  LetterVariable(
      key: 'nama_fasilitas_kesehatan', label: 'Nama Fasilitas Kesehatan'),
  LetterVariable(key: 'nama_rekan_pengganti', label: 'Nama Rekan Pengganti'),
];

String suratPermohonanIzinKontrolKesehatan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_atasan', '... (Nama Atasan/Pimpinan)')}
      <br>
      ${fillVar(vars, 'nama_instansi', '... (Nama Perusahaan/Instansi)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Izin Kontrol Kesehatan</b></p>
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
            <td style="width: 100%">${account?.position ?? ''}</td>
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
      Dengan ini mengajukan permohonan izin meninggalkan pekerjaan pada ${fillVar(vars, 'hari_tanggal_kontrol', '... (Hari/Tanggal Kontrol)')} pukul ${fillVar(vars, 'waktu', '... (Waktu)')} untuk menjalani ${fillVar(vars, 'keperluan_kontrol', '... (Keperluan Kontrol)')} di ${fillVar(vars, 'nama_fasilitas_kesehatan', '... (Nama Fasilitas Kesehatan)')} sesuai jadwal yang telah ditentukan oleh dokter.
    </p>
    <p style="text-align: justify; ">
      Selama saya tidak berada di tempat, pekerjaan saya telah saya koordinasikan dengan ${fillVar(vars, 'nama_rekan_pengganti', '... (Nama Rekan Pengganti)')}. Bukti kunjungan atau surat keterangan dari fasilitas kesehatan akan saya serahkan setelah kembali bekerja.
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
