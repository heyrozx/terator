import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPemberitahuanBerhentiSewaRumahVariables = [
  LetterVariable(key: 'nama_pemilik', label: 'Nama Pemilik Rumah'),
  LetterVariable(
      key: 'alamat_sewa',
      label: 'Alamat Rumah yang Disewa',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'tanggal_mulai_sewa',
      label: 'Tanggal Mulai Sewa',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_berhenti',
      label: 'Tanggal Berhenti Sewa',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Berhenti Sewa',
      type: LetterVariableType.multiline,
      hint: 'mis. pindah tugas ke luar kota'),
  LetterVariable(
      key: 'uang_jaminan',
      label: 'Uang Jaminan (Deposit)',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'rekening_pengembalian',
      label: 'Rekening Pengembalian Deposit',
      hint: 'mis. BCA 1234567890 a.n. Budi Santoso'),
];

String suratPemberitahuanBerhentiSewaRumah(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal: <b>Pemberitahuan Berhenti Sewa Rumah</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Bapak/Ibu ${fillVar(vars, 'nama_pemilik', '... (Nama Pemilik Rumah)')}
      <br>
      Pemilik Rumah
      <br>
      di Tempat
    </p>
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
            <td style="white-space: nowrap">No. Telp</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat Sewa</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_sewa', '... (Alamat Rumah yang Disewa)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      selaku penyewa rumah milik Bapak/Ibu sejak tanggal ${fillVar(vars, 'tanggal_mulai_sewa', '... (Tanggal Mulai Sewa)')}, dengan ini memberitahukan bahwa saya akan berhenti menyewa rumah tersebut terhitung mulai tanggal ${fillVar(vars, 'tanggal_berhenti', '... (Tanggal Berhenti Sewa)')}, dengan alasan ${fillVar(vars, 'alasan', '... (Alasan Berhenti Sewa)')}.
    </p>
    <p style="text-align: justify; ">
      Sebelum tanggal tersebut, saya akan menyelesaikan seluruh kewajiban yang masih ada, termasuk tagihan listrik, air, dan iuran lingkungan, serta mengembalikan rumah dan kuncinya dalam keadaan baik. Saya juga memohon kesediaan Bapak/Ibu untuk mengembalikan uang jaminan (deposit) sebesar ${fillVar(vars, 'uang_jaminan', 'Rp ... (Uang Jaminan)', prefix: 'Rp ')} setelah pemeriksaan kondisi rumah, melalui rekening ${fillVar(vars, 'rekening_pengembalian', '... (Rekening Pengembalian Deposit)')}.
    </p>
    <p style="text-align: justify; ">
      Saya mengucapkan terima kasih atas kerja sama dan kebaikan Bapak/Ibu selama saya menempati rumah tersebut. Mohon maaf apabila selama ini terdapat kekurangan.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pemberitahuan ini saya sampaikan. Atas perhatian Bapak/Ibu, saya ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Hormat saya,</span>
            <br>
            <span style="white-space: nowrap">Penyewa,</span>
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
