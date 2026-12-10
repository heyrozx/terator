import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanKesediaanBekerjaParuhWaktuVariables =
    [
  LetterVariable(key: 'jabatan', label: 'Jabatan'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(
      key: 'hari_kerja', label: 'Hari Kerja', hint: 'mis. Senin sampai Jumat'),
  LetterVariable(
      key: 'jam_kerja',
      label: 'Jam Kerja',
      hint: 'mis. 13.00 sampai 17.00 WIB'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      hint: 'mis. persyaratan penerimaan karyawan paruh waktu'),
];

String suratPernyataanKesediaanBekerjaParuhWaktu(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN</b>
      <br>
      <b>KESEDIAAN BEKERJA PARUH WAKTU</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Yang bertanda tangan di bawah ini:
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
            <td style="white-space: nowrap">Jenis Kelamin</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.gender ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat / Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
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
      Dengan ini menyatakan bersedia bekerja paruh waktu sebagai ${fillVar(vars, 'jabatan', '... (Jabatan)')} di ${fillVar(vars, 'nama_perusahaan', '... (Nama Perusahaan)')}, dengan hari kerja ${fillVar(vars, 'hari_kerja', '... (Hari Kerja)')} pada pukul ${fillVar(vars, 'jam_kerja', '... (Jam Kerja)')}.
    </p>
    <p style="text-align: justify; ">
      Selama bekerja, saya bersedia mematuhi peraturan perusahaan, hadir sesuai jadwal yang disepakati, dan menerima hak sesuai ketentuan bagi pekerja paruh waktu. Saya juga bersedia menerima sanksi sesuai peraturan apabila melanggar pernyataan ini.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini saya buat dengan sebenar-benarnya tanpa paksaan dari pihak mana pun, untuk dipergunakan sebagai ${fillVar(vars, 'keperluan', '... (Keperluan)')}.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Yang menyatakan,</span>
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
