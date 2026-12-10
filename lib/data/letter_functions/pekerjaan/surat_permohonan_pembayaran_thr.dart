import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPembayaranThrVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'hari_raya',
      label: 'Hari Raya Keagamaan',
      hint: 'mis. Idul Fitri/Natal'),
  LetterVariable(
      key: 'tahun',
      label: 'Tahun',
      type: LetterVariableType.number,
      hint: 'mis. 2027'),
  LetterVariable(
      key: 'tanggal_mulai_bekerja',
      label: 'Tanggal Mulai Bekerja',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'masa_kerja', label: 'Masa Kerja', hint: 'mis. 2 tahun 3 bulan'),
  LetterVariable(
      key: 'batas_waktu',
      label: 'Batas Waktu Pembayaran',
      type: LetterVariableType.date),
];

String suratPermohonanPembayaranThr(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Pembayaran Tunjangan Hari Raya (THR)</b>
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
            <td style="white-space: nowrap">Tanggal Mulai Bekerja</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_mulai_bekerja', '... (Tanggal Mulai Bekerja)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Masa Kerja</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'masa_kerja', '... (Masa Kerja)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan Hari Raya ${fillVar(vars, 'hari_raya', '... (Hari Raya Keagamaan)')} tahun ${fillVar(vars, 'tahun', '... (Tahun)')}, dengan ini saya mengajukan permohonan pembayaran Tunjangan Hari Raya (THR) Keagamaan yang menjadi hak saya sebagai karyawan.
    </p>
    <p style="text-align: justify; ">
      Sampai dengan tanggal surat ini dibuat, saya belum menerima pembayaran THR tersebut. Sesuai dengan ketentuan peraturan perundang-undangan di bidang ketenagakerjaan, THR Keagamaan wajib dibayarkan oleh perusahaan paling lambat 7 (tujuh) hari sebelum hari raya keagamaan.
    </p>
    <p style="text-align: justify; ">
      Oleh karena itu, saya memohon kepada Bapak/Ibu agar THR saya dapat dibayarkan paling lambat pada tanggal ${fillVar(vars, 'batas_waktu', '... (Batas Waktu Pembayaran)')}. Apabila terdapat kendala dalam pembayaran, saya berharap dapat memperoleh penjelasan secara tertulis dari perusahaan.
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
