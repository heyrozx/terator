import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanSumberDanaVariables = [
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(key: 'pekerjaan', label: 'Pekerjaan'),
  LetterVariable(
      key: 'nominal_dana',
      label: 'Nominal Dana',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'terbilang',
      label: 'Terbilang',
      hint: 'mis. Lima ratus juta rupiah'),
  LetterVariable(
      key: 'tujuan_penggunaan',
      label: 'Tujuan Penggunaan Dana',
      hint: 'mis. pembelian rumah / penempatan deposito'),
  LetterVariable(
      key: 'sumber_dana',
      label: 'Sumber Dana',
      type: LetterVariableType.multiline,
      hint: 'mis. tabungan dari gaji dan hasil usaha'),
  LetterVariable(
      key: 'pihak_penerima',
      label: 'Pihak Penerima Pernyataan',
      hint: 'mis. PT Bank ABC Tbk'),
];

String suratPernyataanSumberDana(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN SUMBER DANA</b>
    </p>
    <p><br></p>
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
            <td style="white-space: nowrap">Tempat / Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan', '... (Pekerjaan)')}</td>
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
      Dengan ini menyatakan dengan sebenarnya bahwa dana sebesar ${fillVar(vars, 'nominal_dana', 'Rp ... (Nominal Dana)', prefix: 'Rp ')} (${fillVar(vars, 'terbilang', '... (Terbilang)')}) yang akan saya gunakan untuk ${fillVar(vars, 'tujuan_penggunaan', '... (Tujuan Penggunaan Dana)')} berasal dari ${fillVar(vars, 'sumber_dana', '... (Sumber Dana)')}.
    </p>
    <p style="text-align: justify; ">
      Saya menyatakan bahwa dana tersebut diperoleh secara sah dan tidak berasal dari tindak pidana pencucian uang, korupsi, narkotika, pendanaan terorisme, penipuan, maupun tindak kejahatan lainnya sebagaimana diatur dalam peraturan perundang-undangan yang berlaku.
    </p>
    <p style="text-align: justify; ">
      Surat pernyataan ini saya buat untuk memenuhi persyaratan ${fillVar(vars, 'pihak_penerima', '... (Pihak Penerima Pernyataan)')}. Apabila di kemudian hari pernyataan ini terbukti tidak benar, saya bersedia bertanggung jawab sepenuhnya dan menerima segala konsekuensi hukum tanpa melibatkan pihak lain.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini saya buat dengan sebenar-benarnya, dalam keadaan sadar dan tanpa paksaan dari pihak manapun.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Yang menyatakan,</span>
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
