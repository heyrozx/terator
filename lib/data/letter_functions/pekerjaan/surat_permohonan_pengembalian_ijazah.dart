import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPengembalianIjazahVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'dokumen_ditahan',
      label: 'Dokumen yang Ditahan',
      hint: 'mis. Ijazah S1 dan Transkrip Nilai'),
  LetterVariable(key: 'nomor_ijazah', label: 'Nomor Ijazah'),
  LetterVariable(
      key: 'tanggal_penyerahan',
      label: 'Tanggal Penyerahan Dokumen',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_berakhir_kerja',
      label: 'Tanggal Berakhir Hubungan Kerja',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'alasan_berakhir',
      label: 'Alasan Berakhir Hubungan Kerja',
      hint: 'mis. Berakhirnya kontrak kerja/Pengunduran diri'),
];

String suratPermohonanPengembalianIjazah(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Pengembalian Ijazah Asli</b>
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
      Pada tanggal ${fillVar(vars, 'tanggal_penyerahan', '... (Tanggal Penyerahan Dokumen)')}, saya telah menyerahkan dokumen asli berupa ${fillVar(vars, 'dokumen_ditahan', '... (Dokumen yang Ditahan)')} dengan nomor ${fillVar(vars, 'nomor_ijazah', '... (Nomor Ijazah)')} kepada perusahaan sebagai salah satu persyaratan dalam hubungan kerja.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan ${fillVar(vars, 'alasan_berakhir', '... (Alasan Berakhir Hubungan Kerja)')} yang berlaku sejak tanggal ${fillVar(vars, 'tanggal_berakhir_kerja', '... (Tanggal Berakhir Hubungan Kerja)')}, serta seluruh kewajiban saya kepada perusahaan, termasuk serah terima pekerjaan dan pengembalian inventaris, telah saya selesaikan, maka dengan ini saya mengajukan permohonan pengembalian dokumen asli tersebut.
    </p>
    <p style="text-align: justify; ">
      Saya berharap dokumen tersebut dapat dikembalikan dalam waktu dekat dan dalam keadaan utuh, karena akan saya gunakan untuk keperluan pekerjaan dan administrasi selanjutnya.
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
