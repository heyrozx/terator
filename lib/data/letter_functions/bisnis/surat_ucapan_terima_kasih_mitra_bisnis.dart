import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratUcapanTerimaKasihMitraBisnisVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'nama_penerima', label: 'Nama Mitra/Perusahaan'),
  LetterVariable(
      key: 'alamat_penerima',
      label: 'Alamat Mitra',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Perusahaan Anda'),
  LetterVariable(
      key: 'lama_kerjasama',
      label: 'Lama Kerjasama',
      hint: 'mis. 3 (tiga) tahun'),
  LetterVariable(
      key: 'bentuk_kerjasama',
      label: 'Bentuk Kerjasama',
      hint: 'mis. penyediaan bahan baku'),
];

String suratUcapanTerimaKasihMitraBisnis(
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
            <td style="width: 100%"><b>Ucapan Terima Kasih</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_penerima', '... (Nama Mitra/Perusahaan)')}
      <br>
      di ${fillVar(vars, 'alamat_penerima', '... (Alamat Mitra)')}
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Melalui surat ini, kami dari ${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan Anda)')} menyampaikan terima kasih yang sebesar-besarnya atas kepercayaan dan kerjasama yang telah Bapak/Ibu berikan selama ${fillVar(vars, 'lama_kerjasama', '... (Lama Kerjasama)')} dalam ${fillVar(vars, 'bentuk_kerjasama', '... (Bentuk Kerjasama)')}.
    </p>
    <p style="text-align: justify; ">
      Dukungan Bapak/Ibu telah banyak membantu kelancaran dan perkembangan usaha kami. Kami berharap hubungan baik ini dapat terus terjalin dan semakin erat di masa mendatang, serta memberikan manfaat bagi kedua belah pihak.
    </p>
    <p style="text-align: justify; ">
      Apabila terdapat hal yang perlu kami perbaiki dalam pelayanan kami, kami dengan senang hati menerima masukan dari Bapak/Ibu.
    </p>
    <p style="text-align: justify; ">
      Demikian surat ini kami sampaikan. Sekali lagi kami ucapkan terima kasih.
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
