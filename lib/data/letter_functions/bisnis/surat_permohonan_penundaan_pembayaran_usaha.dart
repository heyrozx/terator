import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPenundaanPembayaranUsahaVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'nama_penerima', label: 'Nama Penerima/Perusahaan'),
  LetterVariable(
      key: 'alamat_penerima',
      label: 'Alamat Penerima',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nomor_invoice', label: 'Nomor Invoice/Tagihan'),
  LetterVariable(
      key: 'nominal',
      label: 'Jumlah Tagihan',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'jatuh_tempo',
      label: 'Tanggal Jatuh Tempo',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_pembayaran_baru',
      label: 'Tanggal Pembayaran yang Diajukan',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'alasan_penundaan',
      label: 'Alasan Penundaan',
      type: LetterVariableType.multiline,
      hint: 'mis. pembayaran dari pelanggan kami tertunda'),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Perusahaan Anda'),
];

String suratPermohonanPenundaanPembayaranUsaha(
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
            <td style="width: 100%"><b>Permohonan Penundaan Pembayaran</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_penerima', '... (Nama Penerima/Perusahaan)')}
      <br>
      di ${fillVar(vars, 'alamat_penerima', '... (Alamat Penerima)')}
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Sehubungan dengan tagihan dari Bapak/Ibu kepada ${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan Anda)')} dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nomor Invoice</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_invoice', '... (Nomor Invoice/Tagihan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jumlah Tagihan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nominal', 'Rp ... (Jumlah Tagihan)', prefix: 'Rp ')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jatuh Tempo</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jatuh_tempo', '... (Tanggal Jatuh Tempo)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      dengan ini kami mengajukan permohonan penundaan pembayaran hingga tanggal ${fillVar(vars, 'tanggal_pembayaran_baru', '... (Tanggal Pembayaran yang Diajukan)')}. Permohonan ini kami ajukan karena ${fillVar(vars, 'alasan_penundaan', '... (Alasan Penundaan)')}.
    </p>
    <p style="text-align: justify; ">
      Kami tetap berkomitmen untuk melunasi seluruh tagihan tersebut paling lambat pada tanggal yang kami ajukan di atas. Kami berharap kerjasama yang telah terjalin dengan baik selama ini dapat terus berlanjut.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini kami sampaikan. Atas perhatian dan kebijaksanaan Bapak/Ibu, kami ucapkan terima kasih.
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
