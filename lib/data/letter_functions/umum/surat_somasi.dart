import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratSomasiVariables = [
  LetterVariable(key: 'nama_pihak_tertuju', label: 'Nama Pihak yang Ditegur'),
  LetterVariable(
      key: 'alamat_pihak_tertuju',
      label: 'Alamat Pihak yang Ditegur',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'dasar_hubungan',
      label: 'Dasar Hubungan/Perjanjian',
      type: LetterVariableType.multiline,
      hint: 'mis. perjanjian pinjam meminjam tanggal 1 Maret 2026'),
  LetterVariable(
      key: 'pelanggaran',
      label: 'Uraian Pelanggaran/Kelalaian',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'tuntutan',
      label: 'Tuntutan',
      type: LetterVariableType.multiline,
      hint: 'mis. melunasi sisa utang sebesar Rp 5.000.000'),
  LetterVariable(
      key: 'tenggat_hari',
      label: 'Tenggat Waktu (Hari)',
      type: LetterVariableType.number),
];

String suratSomasi(LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Surat Teguran (Somasi)</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pihak_tertuju', '... (Nama Pihak yang Ditegur)')}
      <br>
      ${fillVar(vars, 'alamat_pihak_tertuju', '... (Alamat Pihak yang Ditegur)')}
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
      Melalui surat ini saya menyampaikan teguran (somasi) kepada Saudara/i ${fillVar(vars, 'nama_pihak_tertuju', '... (Nama Pihak yang Ditegur)')} dengan uraian sebagai berikut:
    </p>
    <ul>
      <li style="text-align: justify; ">Bahwa antara saya dan Saudara/i terdapat hubungan hukum berdasarkan ${fillVar(vars, 'dasar_hubungan', '... (Dasar Hubungan/Perjanjian)')}.</li>
      <li style="text-align: justify; ">Bahwa Saudara/i telah ${fillVar(vars, 'pelanggaran', '... (Uraian Pelanggaran/Kelalaian)')}, sehingga menimbulkan kerugian bagi saya.</li>
      <li style="text-align: justify; ">Bahwa saya telah berupaya menyelesaikan permasalahan ini secara kekeluargaan, namun hingga surat ini dibuat belum ada itikad baik dari Saudara/i.</li>
    </ul>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, saya meminta Saudara/i untuk ${fillVar(vars, 'tuntutan', '... (Tuntutan)')} dalam waktu paling lambat ${fillVar(vars, 'tenggat_hari', '... (Tenggat Waktu)', suffix: ' hari')} sejak surat ini diterima.
    </p>
    <p style="text-align: justify; ">
      Apabila dalam jangka waktu tersebut Saudara/i tidak memenuhi permintaan di atas, dengan sangat menyesal saya akan menempuh upaya hukum sesuai dengan ketentuan peraturan perundang-undangan yang berlaku.
    </p>
    <p style="text-align: justify; ">
      Demikian surat teguran ini saya sampaikan agar menjadi perhatian dan segera ditindaklanjuti.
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
