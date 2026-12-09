import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanCicilanBiayaKuliahVariables = [
  LetterVariable(
      key: 'nama_pimpinan',
      label: 'Nama Pejabat yang Dituju',
      hint: 'mis. Wakil Rektor Bidang Keuangan/Kepala Bagian Keuangan'),
  LetterVariable(
      key: 'semester', label: 'Semester', type: LetterVariableType.number),
  LetterVariable(
      key: 'tahun_akademik',
      label: 'Tahun Akademik',
      hint: 'mis. Semester Ganjil 2026/2027'),
  LetterVariable(
      key: 'jenis_biaya',
      label: 'Jenis Biaya',
      hint: 'mis. UKT/SPP/Biaya Semester'),
  LetterVariable(
      key: 'total_biaya',
      label: 'Total Biaya',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'jumlah_cicilan',
      label: 'Jumlah Cicilan',
      hint: 'mis. 3 (tiga) kali'),
  LetterVariable(
      key: 'nominal_per_cicilan',
      label: 'Nominal per Cicilan',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'jadwal_pembayaran',
      label: 'Jadwal Pembayaran',
      type: LetterVariableType.multiline,
      hint: 'mis. Setiap tanggal 10 mulai September 2026'),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Permohonan',
      type: LetterVariableType.multiline,
      hint: 'mis. Penghasilan Orang Tua Menurun/Orang Tua Sakit'),
];

String suratPermohonanCicilanBiayaKuliah(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Pembayaran Biaya Kuliah secara Bertahap</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pimpinan', '... (Nama Pejabat yang Dituju)')}
      <br>
      ${account?.educationInstitution ?? ''}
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
            <td style="white-space: nowrap">NIM</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationNumber ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Fakultas</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationFaculty ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Program Studi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationStudyProgram ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Semester</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'semester', '... (Semester)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nama Orang Tua/Wali</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.parentName ?? ''}</td>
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
      Dengan ini mengajukan permohonan pembayaran ${fillVar(vars, 'jenis_biaya', '... (Jenis Biaya)')} untuk ${fillVar(vars, 'tahun_akademik', '... (Tahun Akademik)')} sebesar ${fillVar(vars, 'total_biaya', 'Rp ... (Total Biaya)', prefix: 'Rp ')} secara bertahap sebanyak ${fillVar(vars, 'jumlah_cicilan', '... (Jumlah Cicilan)')} dengan nominal ${fillVar(vars, 'nominal_per_cicilan', 'Rp ... (Nominal per Cicilan)', prefix: 'Rp ')} setiap kali pembayaran, sesuai jadwal berikut: ${fillVar(vars, 'jadwal_pembayaran', '... (Jadwal Pembayaran)')}.
    </p>
    <p style="text-align: justify; ">
      Adapun alasan saya mengajukan permohonan ini adalah ${fillVar(vars, 'alasan', '... (Alasan Permohonan)')}, sehingga orang tua/wali saya belum mampu melunasi biaya tersebut sekaligus.
    </p>
    <p style="text-align: justify; ">
      Saya berjanji akan melunasi setiap cicilan tepat waktu sesuai jadwal yang disepakati dan bersedia menerima sanksi akademik maupun administratif sesuai ketentuan yang berlaku apabila lalai memenuhi kewajiban tersebut. Bersama surat ini saya lampirkan fotokopi Kartu Tanda Mahasiswa dan surat keterangan penghasilan orang tua.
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
