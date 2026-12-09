import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPenerimaanTawaranKerjaVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'posisi', label: 'Posisi yang Ditawarkan'),
  LetterVariable(
      key: 'tanggal_surat_tawaran',
      label: 'Tanggal Surat Penawaran',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'gaji',
      label: 'Gaji yang Disepakati',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'tanggal_mulai',
      label: 'Tanggal Mulai Bekerja',
      type: LetterVariableType.date),
];

String suratPenerimaanTawaranKerja(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Penerimaan Tawaran Kerja</b>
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
      Terima kasih atas surat penawaran kerja tertanggal ${fillVar(vars, 'tanggal_surat_tawaran', '... (Tanggal Surat Penawaran)')} untuk posisi ${fillVar(vars, 'posisi', '... (Posisi yang Ditawarkan)')} di ${fillVar(vars, 'nama_perusahaan', '... (Nama Perusahaan)')}. Melalui surat ini, saya yang bertanda tangan di bawah ini:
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
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pendidikan Terakhir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.lastEducation ?? ''}</td>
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
          <tr>
            <td style="white-space: nowrap">Email</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.email ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      menyatakan menerima tawaran kerja tersebut beserta ketentuan yang tercantum di dalamnya, termasuk gaji sebesar ${fillVar(vars, 'gaji', 'Rp ... (Gaji yang Disepakati)', prefix: 'Rp ')} per bulan. Saya siap mulai bekerja pada tanggal ${fillVar(vars, 'tanggal_mulai', '... (Tanggal Mulai Bekerja)')}.
    </p>
    <p style="text-align: justify; ">
      Saya akan segera melengkapi dokumen administrasi yang diperlukan dan mengikuti proses orientasi sesuai arahan perusahaan. Apabila terdapat hal lain yang perlu saya persiapkan sebelum hari pertama bekerja, saya dapat dihubungi melalui nomor telepon atau email di atas.
    </p>
    <p style="text-align: justify; ">
      Saya berterima kasih atas kepercayaan yang diberikan dan berkomitmen untuk memberikan kontribusi terbaik bagi perusahaan. Demikian surat ini saya sampaikan. Atas perhatian Bapak/Ibu, saya ucapkan terima kasih.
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
