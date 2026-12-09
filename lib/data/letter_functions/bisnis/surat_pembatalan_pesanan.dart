import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPembatalanPesananVariables = [
  LetterVariable(key: 'nama_penerima', label: 'Nama Penjual/Perusahaan'),
  LetterVariable(
      key: 'alamat_penerima',
      label: 'Alamat Penjual',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nomor_pesanan', label: 'Nomor Pesanan/PO'),
  LetterVariable(
      key: 'tanggal_pesanan',
      label: 'Tanggal Pesanan',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'rincian_pesanan',
      label: 'Rincian Pesanan',
      type: LetterVariableType.multiline,
      hint: 'mis. 20 rim kertas HVS A4 80 gram'),
  LetterVariable(
      key: 'alasan_pembatalan',
      label: 'Alasan Pembatalan',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'nominal_dibayar',
      label: 'Nominal yang Sudah Dibayar',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'rekening_pengembalian',
      label: 'Rekening Pengembalian Dana',
      hint: 'mis. BCA 1234567890 a.n. Budi'),
];

String suratPembatalanPesanan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_penerima', '... (Nama Penjual/Perusahaan)')}
      <br>
      di ${fillVar(vars, 'alamat_penerima', '... (Alamat Penjual)')}
    </p>
    <p><br></p>
    <p>Perihal: <b>Pembatalan Pesanan</b></p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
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
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Telepon</td>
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
      Dengan ini bermaksud membatalkan pesanan dengan nomor ${fillVar(vars, 'nomor_pesanan', '... (Nomor Pesanan/PO)')} tertanggal ${fillVar(vars, 'tanggal_pesanan', '... (Tanggal Pesanan)')}, dengan rincian ${fillVar(vars, 'rincian_pesanan', '... (Rincian Pesanan)')}.
    </p>
    <p style="text-align: justify; ">
      Adapun pembatalan ini kami lakukan dengan alasan ${fillVar(vars, 'alasan_pembatalan', '... (Alasan Pembatalan)')}.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan pembayaran yang telah kami lakukan sebesar ${fillVar(vars, 'nominal_dibayar', 'Rp ... (Nominal yang Sudah Dibayar)', prefix: 'Rp ')}, kami mohon agar dana tersebut dapat dikembalikan sesuai ketentuan yang berlaku ke rekening ${fillVar(vars, 'rekening_pengembalian', '... (Rekening Pengembalian Dana)')}.
    </p>
    <p style="text-align: justify; ">
      Kami mohon maaf atas ketidaknyamanan yang ditimbulkan dan berharap tetap dapat menjalin kerja sama yang baik di kemudian hari. Demikian surat ini kami sampaikan. Atas perhatian dan pengertiannya, kami ucapkan terima kasih.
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
