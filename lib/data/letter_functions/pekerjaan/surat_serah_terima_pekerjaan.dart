import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratSerahTerimaPekerjaanVariables = [
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari, Tanggal Serah Terima',
      type: LetterVariableType.dateWithDay),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan Pihak Pertama'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(key: 'nama_penerima', label: 'Nama Penerima (Pihak Kedua)'),
  LetterVariable(key: 'nik_penerima', label: 'NIK Karyawan Pihak Kedua'),
  LetterVariable(key: 'jabatan_penerima', label: 'Jabatan Pihak Kedua'),
  LetterVariable(
      key: 'alasan_serah_terima',
      label: 'Alasan Serah Terima',
      hint: 'mis. Pengunduran diri/Mutasi/Cuti panjang'),
  LetterVariable(
      key: 'daftar_pekerjaan',
      label: 'Pekerjaan yang Diserahterimakan',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'daftar_dokumen_aset',
      label: 'Dokumen dan Aset yang Diserahkan',
      type: LetterVariableType.multiline,
      hint:
          'mis. Laptop Dell S/N 12345, kartu akses, arsip kontrak klien 2026'),
  LetterVariable(
      key: 'pekerjaan_tertunda',
      label: 'Pekerjaan yang Belum Selesai',
      type: LetterVariableType.multiline),
];

String suratSerahTerimaPekerjaan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>BERITA ACARA SERAH TERIMA PEKERJAAN</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Pada hari ini, ${fillVar(vars, 'hari_tanggal', '... (Hari, Tanggal Serah Terima)')}, bertempat di ${fillVar(vars, 'nama_perusahaan', '... (Nama Perusahaan)')}, kami yang bertanda tangan di bawah ini:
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
            <td style="white-space: nowrap">NIK Karyawan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_karyawan', '... (NIK Karyawan Pihak Pertama)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jabatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.position ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Divisi/Departemen</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'divisi', '... (Divisi/Departemen)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>PIHAK PERTAMA</b>.
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_penerima', '... (Nama Penerima)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK Karyawan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_penerima', '... (NIK Karyawan Pihak Kedua)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jabatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jabatan_penerima', '... (Jabatan Pihak Kedua)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Divisi/Departemen</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'divisi', '... (Divisi/Departemen)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>PIHAK KEDUA</b>.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan ${fillVar(vars, 'alasan_serah_terima', '... (Alasan Serah Terima)')}, PIHAK PERTAMA menyerahkan tugas, tanggung jawab, dokumen, dan aset pekerjaan kepada PIHAK KEDUA, dan PIHAK KEDUA menyatakan telah menerimanya, dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'daftar_pekerjaan', '... (Pekerjaan yang Diserahterimakan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Dokumen dan Aset</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'daftar_dokumen_aset', '... (Dokumen dan Aset yang Diserahkan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Belum Selesai</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan_tertunda', '... (Pekerjaan yang Belum Selesai)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sejak berita acara ini ditandatangani, tanggung jawab atas pekerjaan, dokumen, dan aset tersebut beralih kepada PIHAK KEDUA. PIHAK PERTAMA bersedia memberikan penjelasan apabila di kemudian hari terdapat hal yang perlu dikonfirmasi terkait pekerjaan yang diserahterimakan.
    </p>
    <p style="text-align: justify; ">
      Demikian berita acara serah terima pekerjaan ini dibuat dengan sebenar-benarnya dan ditandatangani oleh kedua belah pihak untuk dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <table border="0" style="width:100%">
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Yang Menerima,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Yang Menyerahkan,</span>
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
            <span style="white-space: nowrap">( ${fillVar(vars, 'nama_penerima', '... (Nama Penerima)')} )</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">( ${account?.name ?? ''} )</span>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
