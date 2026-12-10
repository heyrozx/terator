import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratLaporanKecelakaanKerjaVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'hari_tanggal_kejadian',
      label: 'Hari/Tanggal Kejadian',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu_kejadian', label: 'Waktu Kejadian', hint: 'mis. 10.30 WIB'),
  LetterVariable(
      key: 'lokasi_kejadian',
      label: 'Lokasi Kejadian',
      hint: 'mis. Area gudang produksi lantai 1'),
  LetterVariable(
      key: 'kronologi',
      label: 'Kronologi Kejadian',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'akibat_kecelakaan',
      label: 'Akibat/Cedera yang Dialami',
      type: LetterVariableType.multiline,
      hint: 'mis. Luka robek pada tangan kiri'),
  LetterVariable(
      key: 'tindakan_pertolongan',
      label: 'Tindakan Pertolongan',
      type: LetterVariableType.multiline,
      hint: 'mis. Dibawa ke klinik perusahaan, lalu dirujuk ke RS'),
  LetterVariable(key: 'nama_saksi', label: 'Nama Saksi'),
];

String suratLaporanKecelakaanKerja(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Laporan Kecelakaan Kerja</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pimpinan_hrd', '... (Nama Pimpinan/HRD)')}
      <br>
      ${fillVar(vars, 'nama_perusahaan', '... (Nama Perusahaan)')}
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
            <td style="white-space: nowrap">NIK Karyawan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_karyawan', '... (NIK Karyawan)')}</td>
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
      Dengan ini melaporkan bahwa saya telah mengalami kecelakaan kerja dengan keterangan sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Hari/Tanggal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hari_tanggal_kejadian', '... (Hari/Tanggal Kejadian)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Waktu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'waktu_kejadian', '... (Waktu Kejadian)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Lokasi Kejadian</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'lokasi_kejadian', '... (Lokasi Kejadian)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Kronologi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'kronologi', '... (Kronologi Kejadian)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Akibat/Cedera</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'akibat_kecelakaan', '... (Akibat/Cedera yang Dialami)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tindakan Pertolongan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tindakan_pertolongan', '... (Tindakan Pertolongan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Saksi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_saksi', '... (Nama Saksi)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Kecelakaan tersebut terjadi pada saat saya sedang menjalankan tugas pekerjaan. Sehubungan dengan hal tersebut, saya memohon agar perusahaan dapat menindaklanjuti laporan ini, termasuk pengurusan jaminan kecelakaan kerja sesuai dengan ketentuan yang berlaku. Dokumen pendukung seperti surat keterangan dokter dan kuitansi pengobatan akan saya serahkan apabila diperlukan.
    </p>
    <p style="text-align: justify; ">
      Demikian laporan ini saya buat dengan sebenar-benarnya. Atas perhatian dan bantuan Bapak/Ibu, saya ucapkan terima kasih.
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
