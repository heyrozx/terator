import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPengangkatanKaryawanTetapVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'status_saat_ini',
      label: 'Status Kepegawaian Saat Ini',
      type: LetterVariableType.choice,
      options: [
        'Karyawan Kontrak (PKWT)',
        'Karyawan Masa Percobaan',
        'Karyawan Harian Lepas'
      ]),
  LetterVariable(
      key: 'tanggal_mulai_bekerja',
      label: 'Tanggal Mulai Bekerja',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_berakhir_kontrak',
      label: 'Tanggal Berakhir Kontrak',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'pencapaian',
      label: 'Pencapaian Selama Bekerja',
      type: LetterVariableType.multiline,
      hint:
          'mis. Mencapai target penjualan 110% selama 6 bulan berturut-turut'),
];

String suratPermohonanPengangkatanKaryawanTetap(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Pengangkatan sebagai Karyawan Tetap</b>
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
            <td style="white-space: nowrap">Status Saat Ini</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'status_saat_ini', '... (Status Kepegawaian Saat Ini)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Mulai Bekerja</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_mulai_bekerja', '... (Tanggal Mulai Bekerja)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan kepada Bapak/Ibu agar saya dapat diangkat sebagai karyawan tetap di ${fillVar(vars, 'nama_perusahaan', '... (Nama Perusahaan)')}. Masa kerja saya dengan status saat ini akan berakhir pada tanggal ${fillVar(vars, 'tanggal_berakhir_kontrak', '... (Tanggal Berakhir Kontrak)')}.
    </p>
    <p style="text-align: justify; ">
      Selama bekerja, saya telah berupaya melaksanakan tugas dengan penuh tanggung jawab, disiplin, dan mematuhi peraturan perusahaan. Beberapa hasil kerja yang telah saya capai antara lain ${fillVar(vars, 'pencapaian', '... (Pencapaian Selama Bekerja)')}.
    </p>
    <p style="text-align: justify; ">
      Saya berharap dapat terus berkembang dan memberikan kontribusi jangka panjang bagi perusahaan. Saya juga bersedia mengikuti proses penilaian atau evaluasi yang ditetapkan perusahaan sebagai bahan pertimbangan atas permohonan ini.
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
