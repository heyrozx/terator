import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPenolakanPenawaranBisnisVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'nama_penerima', label: 'Nama Penerima/Perusahaan'),
  LetterVariable(
      key: 'alamat_penerima',
      label: 'Alamat Penerima',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nomor_surat_penawaran', label: 'Nomor Surat Penawaran'),
  LetterVariable(
      key: 'tanggal_surat_penawaran',
      label: 'Tanggal Surat Penawaran',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'perihal_penawaran',
      label: 'Perihal Penawaran',
      hint: 'mis. penawaran pengadaan alat tulis kantor'),
  LetterVariable(
      key: 'alasan_penolakan',
      label: 'Alasan Penolakan',
      type: LetterVariableType.multiline,
      hint: 'mis. kebutuhan tersebut sudah dipenuhi oleh pemasok lain'),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Perusahaan Anda'),
];

String suratPenolakanPenawaranBisnis(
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
            <td style="width: 100%"><b>Jawaban atas Surat Penawaran</b></td>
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
      Terima kasih atas surat penawaran Bapak/Ibu nomor ${fillVar(vars, 'nomor_surat_penawaran', '... (Nomor Surat Penawaran)')} tanggal ${fillVar(vars, 'tanggal_surat_penawaran', '... (Tanggal Surat Penawaran)')} perihal ${fillVar(vars, 'perihal_penawaran', '... (Perihal Penawaran)')} yang telah kami terima dan pelajari dengan saksama.
    </p>
    <p style="text-align: justify; ">
      Setelah melalui pertimbangan, dengan berat hati kami sampaikan bahwa ${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan Anda)')} belum dapat menerima penawaran tersebut untuk saat ini. Hal ini dikarenakan ${fillVar(vars, 'alasan_penolakan', '... (Alasan Penolakan)')}.
    </p>
    <p style="text-align: justify; ">
      Keputusan ini tidak mengurangi penghargaan kami atas penawaran yang Bapak/Ibu berikan. Kami tetap terbuka untuk kemungkinan kerjasama pada kesempatan lain apabila kebutuhan kami telah sesuai.
    </p>
    <p style="text-align: justify; ">
      Demikian surat ini kami sampaikan. Atas perhatian dan pengertian Bapak/Ibu, kami ucapkan terima kasih.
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
