import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPembatalanPengunduranDiriVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'tanggal_surat_pengunduran',
      label: 'Tanggal Surat Pengunduran Diri',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_efektif',
      label: 'Tanggal Efektif Pengunduran Diri',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'alasan_pembatalan',
      label: 'Alasan Pembatalan',
      type: LetterVariableType.multiline,
      hint:
          'mis. Permasalahan keluarga yang menjadi alasan pengunduran diri telah teratasi'),
];

String suratPermohonanPembatalanPengunduranDiri(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Pembatalan Pengunduran Diri</b>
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
      Sehubungan dengan surat pengunduran diri yang telah saya ajukan pada tanggal ${fillVar(vars, 'tanggal_surat_pengunduran', '... (Tanggal Surat Pengunduran Diri)')} dengan tanggal efektif ${fillVar(vars, 'tanggal_efektif', '... (Tanggal Efektif Pengunduran Diri)')}, dengan ini saya mengajukan permohonan untuk membatalkan pengunduran diri tersebut.
    </p>
    <p style="text-align: justify; ">
      Adapun alasan pembatalan ini adalah ${fillVar(vars, 'alasan_pembatalan', '... (Alasan Pembatalan)')}. Saya masih memiliki keinginan yang kuat untuk terus bekerja dan berkontribusi bagi perusahaan.
    </p>
    <p style="text-align: justify; ">
      Apabila permohonan ini disetujui, saya berkomitmen untuk bekerja dengan penuh tanggung jawab dan mematuhi seluruh peraturan perusahaan. Saya juga menghormati sepenuhnya apa pun keputusan yang diambil oleh perusahaan atas permohonan ini.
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
