import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPenghapusanDendaVariables = [
  LetterVariable(
      key: 'nama_instansi',
      label: 'Nama Bank/Lembaga Pembiayaan',
      hint: 'mis. PT Adira Finance Cabang Bekasi'),
  LetterVariable(
      key: 'nomor_kontrak', label: 'Nomor Kontrak/Rekening Pinjaman'),
  LetterVariable(
      key: 'periode_keterlambatan',
      label: 'Periode Keterlambatan',
      hint: 'mis. Agustus sampai Oktober 2026'),
  LetterVariable(
      key: 'nominal_denda',
      label: 'Nominal Denda',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Keterlambatan',
      type: LetterVariableType.multiline,
      hint: 'mis. Dirawat di rumah sakit selama dua bulan'),
  LetterVariable(
      key: 'tanggal_pembayaran',
      label: 'Tanggal Pelunasan Tunggakan',
      type: LetterVariableType.date),
];

String suratPermohonanPenghapusanDenda(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Pimpinan ${fillVar(vars, 'nama_instansi', '... (Nama Bank/Lembaga Pembiayaan)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Penghapusan Denda Keterlambatan</b></p>
    <p><br></p>
    <p style="text-align: justify; ">
      Dengan Hormat,
    </p>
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
            <td style="white-space: nowrap">No. Kontrak/Rekening</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_kontrak', '... (Nomor Kontrak/Rekening Pinjaman)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adalah nasabah ${fillVar(vars, 'nama_instansi', '... (Nama Bank/Lembaga Pembiayaan)')} yang mengalami keterlambatan pembayaran angsuran pada periode ${fillVar(vars, 'periode_keterlambatan', '... (Periode Keterlambatan)')}, sehingga dikenakan denda keterlambatan sebesar ${fillVar(vars, 'nominal_denda', 'Rp ... (Nominal Denda)', prefix: 'Rp ')}.
    </p>
    <p style="text-align: justify; ">
      Keterlambatan tersebut terjadi bukan karena kesengajaan, melainkan disebabkan oleh ${fillVar(vars, 'alasan', '... (Alasan Keterlambatan)')}. Sebagai bentuk itikad baik, saya akan melunasi seluruh tunggakan pokok dan bunga pada tanggal ${fillVar(vars, 'tanggal_pembayaran', '... (Tanggal Pelunasan Tunggakan)')}.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, saya memohon kebijaksanaan Bapak/Ibu untuk menghapuskan atau memberikan keringanan atas denda keterlambatan tersebut. Saya berkomitmen untuk membayar angsuran berikutnya tepat waktu.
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
