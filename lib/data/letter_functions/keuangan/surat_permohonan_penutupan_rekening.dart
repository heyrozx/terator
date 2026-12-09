import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPenutupanRekeningVariables = [
  LetterVariable(key: 'nama_bank', label: 'Nama Bank'),
  LetterVariable(key: 'cabang', label: 'Kantor Cabang'),
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(
      key: 'jenis_rekening',
      label: 'Jenis Rekening',
      hint: 'mis. Tabungan/Giro'),
  LetterVariable(
      key: 'nomor_rekening',
      label: 'Nomor Rekening',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'alasan_penutupan',
      label: 'Alasan Penutupan',
      type: LetterVariableType.multiline,
      hint: 'mis. Rekening sudah tidak digunakan lagi'),
  LetterVariable(
      key: 'pengalihan_saldo',
      label: 'Pengalihan Sisa Saldo',
      type: LetterVariableType.multiline,
      hint: 'mis. Diambil tunai / Ditransfer ke rekening ... a.n. ...'),
];

String suratPermohonanPenutupanRekening(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Pimpinan ${fillVar(vars, 'nama_bank', '... (Nama Bank)')}
      <br>
      Kantor Cabang ${fillVar(vars, 'cabang', '... (Kantor Cabang)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Penutupan Rekening</b></p>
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
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK)')}</td>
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
      Dengan ini mengajukan permohonan penutupan rekening ${fillVar(vars, 'jenis_rekening', '... (Jenis Rekening)')} atas nama saya dengan nomor rekening ${fillVar(vars, 'nomor_rekening', '... (Nomor Rekening)')} di ${fillVar(vars, 'nama_bank', '... (Nama Bank)')} Kantor Cabang ${fillVar(vars, 'cabang', '... (Kantor Cabang)')}. Adapun alasan penutupan rekening tersebut adalah ${fillVar(vars, 'alasan_penutupan', '... (Alasan Penutupan)')}.
    </p>
    <p style="text-align: justify; ">
      Sisa saldo pada rekening tersebut setelah dikurangi biaya penutupan mohon untuk ${fillVar(vars, 'pengalihan_saldo', '... (Pengalihan Sisa Saldo)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai kelengkapan, bersama ini saya lampirkan:
    </p>
    <ul>
      <li style="text-align: justify; ">Buku tabungan asli</li>
      <li style="text-align: justify; ">Kartu ATM/debit</li>
      <li style="text-align: justify; ">Fotokopi KTP</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya buat. Atas perhatian dan bantuan Bapak/Ibu, saya ucapkan terima kasih.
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
