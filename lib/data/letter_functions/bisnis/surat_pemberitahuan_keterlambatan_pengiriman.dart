import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPemberitahuanKeterlambatanPengirimanVariables =
    [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'nama_penerima', label: 'Nama Pelanggan/Perusahaan'),
  LetterVariable(
      key: 'alamat_penerima',
      label: 'Alamat Pelanggan',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nomor_pesanan', label: 'Nomor Pesanan'),
  LetterVariable(
      key: 'tanggal_pesanan',
      label: 'Tanggal Pesanan',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'nama_barang',
      label: 'Nama Barang/Pesanan',
      hint: 'mis. 100 unit kemeja seragam'),
  LetterVariable(
      key: 'tanggal_semula',
      label: 'Jadwal Pengiriman Semula',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_baru',
      label: 'Perkiraan Jadwal Pengiriman Baru',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'alasan_keterlambatan',
      label: 'Alasan Keterlambatan',
      type: LetterVariableType.multiline,
      hint: 'mis. keterlambatan pasokan bahan baku'),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Perusahaan Anda'),
];

String suratPemberitahuanKeterlambatanPengiriman(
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
            <td style="white-space: nowrap">Lampiran</td>
            <td>:&nbsp</td>
            <td style="width: 100%">-</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Perihal</td>
            <td>:&nbsp</td>
            <td style="width: 100%"><b>Pemberitahuan Keterlambatan Pengiriman</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_penerima', '... (Nama Pelanggan/Perusahaan)')}
      <br>
      di ${fillVar(vars, 'alamat_penerima', '... (Alamat Pelanggan)')}
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Terima kasih atas kepercayaan Bapak/Ibu kepada kami. Melalui surat ini, kami memberitahukan bahwa pengiriman pesanan Bapak/Ibu dengan rincian berikut mengalami keterlambatan:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nomor Pesanan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_pesanan', '... (Nomor Pesanan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tanggal Pesanan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_pesanan', '... (Tanggal Pesanan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Barang/Pesanan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_barang', '... (Nama Barang/Pesanan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jadwal Semula</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_semula', '... (Jadwal Pengiriman Semula)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jadwal Baru</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_baru', '... (Perkiraan Jadwal Pengiriman Baru)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Keterlambatan ini disebabkan oleh ${fillVar(vars, 'alasan_keterlambatan', '... (Alasan Keterlambatan)')}. Kami sedang mengupayakan agar pesanan dapat dikirim secepatnya sesuai jadwal baru di atas.
    </p>
    <p style="text-align: justify; ">
      Kami mohon maaf atas ketidaknyamanan yang ditimbulkan. Apabila Bapak/Ibu memerlukan informasi lebih lanjut, silakan menghubungi kami melalui nomor ${account?.telephone ?? ''} atau email ${account?.email ?? ''}.
    </p>
    <p style="text-align: justify; ">
      Demikian pemberitahuan ini kami sampaikan. Atas pengertian dan kesabaran Bapak/Ibu, kami ucapkan terima kasih.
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
