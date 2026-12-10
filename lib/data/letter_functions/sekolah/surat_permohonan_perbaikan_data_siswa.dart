import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPerbaikanDataSiswaVariables = [
  LetterVariable(key: 'nama_kepala_sekolah', label: 'Nama Kepala Sekolah'),
  LetterVariable(key: 'nisn', label: 'NISN'),
  LetterVariable(
      key: 'jenis_data',
      label: 'Data yang Diperbaiki',
      hint: 'mis. Nama Lengkap/Tanggal Lahir/Nama Ibu Kandung'),
  LetterVariable(key: 'data_tertulis', label: 'Data yang Tertulis'),
  LetterVariable(key: 'data_seharusnya', label: 'Data yang Seharusnya'),
  LetterVariable(
      key: 'dokumen_pendukung',
      label: 'Dokumen Pendukung',
      hint: 'mis. Akta Kelahiran/Kartu Keluarga'),
];

String suratPermohonanPerbaikanDataSiswa(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Perbaikan Data Siswa</b>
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
      Saya yang bertanda tangan di bawah ini selaku orang tua/wali dari siswa:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama Siswa</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.name ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIS</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationNumber ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NISN</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nisn', '... (NISN)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Kelas</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationClass ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nama Orang Tua/Wali</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.parentName ?? ''}</td>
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
      Dengan ini mengajukan permohonan perbaikan data anak kami pada data pokok sekolah, dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Data yang Diperbaiki</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jenis_data', '... (Data yang Diperbaiki)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tertulis</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'data_tertulis', '... (Data yang Tertulis)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Seharusnya</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'data_seharusnya', '... (Data yang Seharusnya)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Perbaikan ini kami ajukan agar data siswa sesuai dengan dokumen kependudukan dan tidak menimbulkan kesalahan pada rapor maupun ijazah. Sebagai bukti, bersama surat ini kami lampirkan fotokopi ${fillVar(vars, 'dokumen_pendukung', '... (Dokumen Pendukung)')}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan kebijaksanaan Bapak/Ibu, saya ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Orang Tua/Wali Siswa,</span>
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
              <span style="white-space: nowrap">( ${account?.parentName ?? ''} )</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
