import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanKasbonKaryawanVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'nominal',
      label: 'Nominal Pinjaman',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'nominal_terbilang',
      label: 'Nominal Terbilang',
      hint: 'mis. Tiga juta rupiah'),
  LetterVariable(
      key: 'jumlah_angsuran',
      label: 'Jumlah Angsuran',
      hint: 'mis. 3 (tiga) kali'),
  LetterVariable(
      key: 'nominal_angsuran',
      label: 'Nominal per Angsuran',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'bulan_mulai_potong',
      label: 'Mulai Dipotong pada Gaji Bulan',
      hint: 'mis. Januari 2027'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      type: LetterVariableType.multiline,
      hint: 'mis. Biaya pengobatan anggota keluarga'),
];

String suratPermohonanKasbonKaryawan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Kasbon/Pinjaman Karyawan</b>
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
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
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
      Dengan ini mengajukan permohonan kasbon/pinjaman kepada perusahaan sebesar ${fillVar(vars, 'nominal', 'Rp ... (Nominal Pinjaman)', prefix: 'Rp ')} (${fillVar(vars, 'nominal_terbilang', '... (Nominal Terbilang)')}) yang akan saya gunakan untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan)')}.
    </p>
    <p style="text-align: justify; ">
      Pinjaman tersebut akan saya kembalikan melalui pemotongan gaji sebanyak ${fillVar(vars, 'jumlah_angsuran', '... (Jumlah Angsuran)')} dengan nominal ${fillVar(vars, 'nominal_angsuran', 'Rp ... (Nominal per Angsuran)', prefix: 'Rp ')} setiap bulan, dimulai pada gaji bulan ${fillVar(vars, 'bulan_mulai_potong', '... (Mulai Dipotong pada Gaji Bulan)')}.
    </p>
    <p style="text-align: justify; ">
      Apabila sebelum pinjaman lunas saya mengundurkan diri atau hubungan kerja saya berakhir karena sebab apa pun, saya bersedia sisa pinjaman diperhitungkan dari hak-hak yang saya terima atau melunasinya secara langsung kepada perusahaan.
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
