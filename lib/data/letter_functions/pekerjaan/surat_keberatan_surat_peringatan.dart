import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKeberatanSuratPeringatanVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'jenis_sp',
      label: 'Jenis Surat Peringatan',
      type: LetterVariableType.choice,
      options: [
        'Surat Peringatan Pertama (SP-1)',
        'Surat Peringatan Kedua (SP-2)',
        'Surat Peringatan Ketiga (SP-3)'
      ]),
  LetterVariable(key: 'nomor_sp', label: 'Nomor Surat Peringatan'),
  LetterVariable(
      key: 'tanggal_sp',
      label: 'Tanggal Surat Peringatan',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'pelanggaran_dituduhkan',
      label: 'Pelanggaran yang Dituduhkan',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'penjelasan',
      label: 'Penjelasan/Fakta Sebenarnya',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'bukti',
      label: 'Bukti Pendukung',
      type: LetterVariableType.multiline,
      hint:
          'mis. Rekap absensi, surat keterangan dokter, tangkapan layar percakapan'),
];

String suratKeberatanSuratPeringatan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Keberatan atas Surat Peringatan</b>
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
          <tr>
            <td style="white-space: nowrap">No. Telp</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini menyampaikan keberatan atas ${fillVar(vars, 'jenis_sp', '... (Jenis Surat Peringatan)')} Nomor ${fillVar(vars, 'nomor_sp', '... (Nomor Surat Peringatan)')} tertanggal ${fillVar(vars, 'tanggal_sp', '... (Tanggal Surat Peringatan)')} yang diberikan kepada saya atas dugaan pelanggaran ${fillVar(vars, 'pelanggaran_dituduhkan', '... (Pelanggaran yang Dituduhkan)')}.
    </p>
    <p style="text-align: justify; ">
      Adapun keberatan saya didasarkan pada penjelasan berikut: ${fillVar(vars, 'penjelasan', '... (Penjelasan/Fakta Sebenarnya)')}. Untuk mendukung penjelasan tersebut, bersama surat ini saya lampirkan ${fillVar(vars, 'bukti', '... (Bukti Pendukung)')}.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, saya memohon kepada Bapak/Ibu untuk meninjau kembali surat peringatan tersebut dan memberikan kesempatan kepada saya untuk menyampaikan klarifikasi secara langsung melalui forum bipartit. Saya tetap menghormati peraturan perusahaan dan berkomitmen untuk bekerja dengan sebaik-baiknya.
    </p>
    <p style="text-align: justify; ">
      Demikian surat keberatan ini saya sampaikan dengan sebenar-benarnya. Atas perhatian dan kebijaksanaan Bapak/Ibu, saya ucapkan terima kasih.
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
