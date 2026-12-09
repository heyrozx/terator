import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPemberitahuanLiburOperasionalVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Perusahaan'),
  LetterVariable(
      key: 'alasan_libur',
      label: 'Alasan Libur',
      hint: 'mis. libur Hari Raya Idulfitri / renovasi toko'),
  LetterVariable(
      key: 'tanggal_mulai',
      label: 'Tanggal Mulai Libur',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_selesai',
      label: 'Tanggal Selesai Libur',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_buka',
      label: 'Tanggal Kembali Beroperasi',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'batas_pesanan',
      label: 'Batas Akhir Pesanan',
      type: LetterVariableType.date),
];

String suratPemberitahuanLiburOperasional(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nomor</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_surat', '... (Nomor Surat)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Perihal</td>
            <td>:&nbsp</td>
            <td style="width: 100%"><b>Pemberitahuan Libur Operasional</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Bapak/Ibu Pelanggan dan Mitra Usaha
      <br>
      ${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Bersama surat ini kami memberitahukan bahwa sehubungan dengan ${fillVar(vars, 'alasan_libur', '... (Alasan Libur)')}, ${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan)')} akan menghentikan sementara kegiatan operasional, termasuk pelayanan, pemrosesan pesanan, dan pengiriman barang, pada:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Tanggal Libur</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_mulai', '... (Tanggal Mulai Libur)')} s.d. ${fillVar(vars, 'tanggal_selesai', '... (Tanggal Selesai Libur)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Kembali Beroperasi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_buka', '... (Tanggal Kembali Beroperasi)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Batas Akhir Pesanan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'batas_pesanan', '... (Batas Akhir Pesanan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Pesanan yang masuk setelah batas akhir tersebut akan kami proses secara berurutan setelah kami kembali beroperasi. Untuk keperluan mendesak selama masa libur, Bapak/Ibu dapat menghubungi kami melalui nomor ${account?.telephone ?? ''} atau email ${account?.email ?? ''}.
    </p>
    <p style="text-align: justify; ">
      Kami mohon maaf atas ketidaknyamanan yang ditimbulkan. Demikian pemberitahuan ini kami sampaikan. Atas perhatian dan pengertian Bapak/Ibu, kami ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Hormat kami,</span>
            <br>
            <span style="white-space: nowrap">${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan)')}</span>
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
              <span style="white-space: nowrap">${account?.name ?? ''}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
