import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPenawaranKerjasamaUsahaVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'nama_penerima', label: 'Nama Penerima/Perusahaan'),
  LetterVariable(
      key: 'alamat_penerima',
      label: 'Alamat Penerima',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Perusahaan Anda'),
  LetterVariable(
      key: 'bidang_usaha',
      label: 'Bidang Usaha',
      hint: 'mis. produksi makanan ringan'),
  LetterVariable(
      key: 'bentuk_kerjasama',
      label: 'Bentuk Kerjasama',
      type: LetterVariableType.multiline,
      hint: 'mis. penyediaan produk untuk dijual di toko Bapak/Ibu'),
  LetterVariable(
      key: 'keuntungan_kerjasama',
      label: 'Keuntungan bagi Mitra',
      type: LetterVariableType.multiline,
      hint: 'mis. harga khusus mitra dan pengiriman gratis'),
];

String suratPenawaranKerjasamaUsaha(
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
            <td style="width: 100%">1 (satu) berkas profil usaha</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Perihal</td>
            <td>:&nbsp</td>
            <td style="width: 100%"><b>Penawaran Kerjasama</b></td>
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
      Perkenalkan, kami dari ${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan Anda)')}, usaha yang bergerak di bidang ${fillVar(vars, 'bidang_usaha', '... (Bidang Usaha)')}. Melalui surat ini, kami bermaksud mengajukan penawaran kerjasama kepada Bapak/Ibu dalam bentuk ${fillVar(vars, 'bentuk_kerjasama', '... (Bentuk Kerjasama)')}.
    </p>
    <p style="text-align: justify; ">
      Melalui kerjasama ini, kami menawarkan beberapa keuntungan, antara lain ${fillVar(vars, 'keuntungan_kerjasama', '... (Keuntungan bagi Mitra)')}. Rincian ketentuan kerjasama dapat kami sampaikan lebih lanjut dan dibicarakan bersama sesuai kesepakatan kedua belah pihak.
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama surat ini kami lampirkan profil usaha kami. Apabila Bapak/Ibu berminat, Bapak/Ibu dapat menghubungi kami melalui nomor ${account?.telephone ?? ''} atau email ${account?.email ?? ''}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat penawaran kerjasama ini kami sampaikan. Besar harapan kami dapat menjalin kerjasama yang saling menguntungkan. Atas perhatian Bapak/Ibu, kami ucapkan terima kasih.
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
