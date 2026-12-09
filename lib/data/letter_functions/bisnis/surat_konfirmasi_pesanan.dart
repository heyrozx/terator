import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKonfirmasiPesananVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'nama_pemesan', label: 'Nama Pemesan/Perusahaan'),
  LetterVariable(
      key: 'alamat_pemesan',
      label: 'Alamat Pemesan',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nomor_pesanan', label: 'Nomor Pesanan/PO'),
  LetterVariable(
      key: 'tanggal_pesanan',
      label: 'Tanggal Pesanan',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'total_harga',
      label: 'Total Harga',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'metode_pembayaran',
      label: 'Metode Pembayaran',
      type: LetterVariableType.choice,
      options: ['Tunai', 'Transfer Bank', 'Tempo/Kredit']),
  LetterVariable(
      key: 'batas_pembayaran',
      label: 'Batas Waktu Pembayaran',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_pengiriman',
      label: 'Perkiraan Tanggal Pengiriman',
      type: LetterVariableType.date),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Perusahaan Anda'),
];

String suratKonfirmasiPesanan(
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
            <td style="width: 100%"><b>Konfirmasi Pesanan</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pemesan', '... (Nama Pemesan/Perusahaan)')}
      <br>
      di ${fillVar(vars, 'alamat_pemesan', '... (Alamat Pemesan)')}
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Terima kasih atas kepercayaan Bapak/Ibu kepada ${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan Anda)')}. Bersama surat ini kami mengonfirmasi bahwa pesanan Bapak/Ibu dengan nomor ${fillVar(vars, 'nomor_pesanan', '... (Nomor Pesanan/PO)')} tertanggal ${fillVar(vars, 'tanggal_pesanan', '... (Tanggal Pesanan)')} telah kami terima dan siap kami proses dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="1" style="width:100%">
        <tbody>
          <tr>
            <td style="text-align: center;"><b>No</b></td>
            <td style="text-align: center;"><b>Nama Barang/Jasa</b></td>
            <td style="text-align: center;"><b>Jumlah</b></td>
            <td style="text-align: center;"><b>Harga Satuan</b></td>
            <td style="text-align: center;"><b>Subtotal</b></td>
          </tr>
          <tr>
            <td style="text-align: center;">1</td>
            <td><b>... (Nama Barang)</b></td>
            <td style="text-align: center;"><b>...</b></td>
            <td><b>Rp ...</b></td>
            <td><b>Rp ...</b></td>
          </tr>
          <tr>
            <td style="text-align: center;">2</td>
            <td><b>... (Nama Barang)</b></td>
            <td style="text-align: center;"><b>...</b></td>
            <td><b>Rp ...</b></td>
            <td><b>Rp ...</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Total Harga</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'total_harga', 'Rp ... (Total Harga)', prefix: 'Rp ')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Metode Pembayaran</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'metode_pembayaran', '... (Metode Pembayaran)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Batas Pembayaran</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'batas_pembayaran', '... (Batas Waktu Pembayaran)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Perkiraan Pengiriman</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_pengiriman', '... (Perkiraan Tanggal Pengiriman)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Mohon Bapak/Ibu memeriksa kembali rincian di atas. Apabila terdapat ketidaksesuaian, kami harap dapat segera menghubungi kami sebelum barang dikirimkan melalui nomor ${account?.telephone ?? ''} atau email ${account?.email ?? ''}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat konfirmasi pesanan ini kami sampaikan. Atas kerja sama yang baik, kami ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Hormat kami,</span>
            <br>
            <span style="white-space: nowrap">${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan Anda)')}</span>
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
