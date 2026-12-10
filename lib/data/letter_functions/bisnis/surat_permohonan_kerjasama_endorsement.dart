import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanKerjasamaEndorsementVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'nama_penerima', label: 'Nama Influencer/Kreator'),
  LetterVariable(
      key: 'akun_media_sosial',
      label: 'Akun Media Sosial',
      hint: 'mis. @namaakun (Instagram)'),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Perusahaan Anda'),
  LetterVariable(key: 'nama_produk', label: 'Nama Produk'),
  LetterVariable(
      key: 'bentuk_konten',
      label: 'Bentuk Konten',
      type: LetterVariableType.multiline,
      hint: 'mis. 1 video Reels dan 3 Instagram Story'),
  LetterVariable(
      key: 'periode',
      label: 'Periode Kerjasama',
      hint: 'mis. 1 - 31 Januari 2027'),
  LetterVariable(
      key: 'imbalan',
      label: 'Imbalan/Fee',
      type: LetterVariableType.multiline,
      hint: 'mis. Rp 1.500.000 dan produk gratis'),
];

String suratPermohonanKerjasamaEndorsement(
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
            <td style="width: 100%"><b>Permohonan Kerjasama Endorsement</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_penerima', '... (Nama Influencer/Kreator)')}
      <br>
      ${fillVar(vars, 'akun_media_sosial', '... (Akun Media Sosial)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Perkenalkan, kami dari ${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan Anda)')}. Kami telah mengikuti konten yang Bapak/Ibu/Saudara/i buat dan menilai bahwa gaya serta audiens Anda sesuai dengan produk kami. Oleh karena itu, kami bermaksud mengajak Anda bekerja sama untuk mempromosikan produk ${fillVar(vars, 'nama_produk', '... (Nama Produk)')} dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Bentuk Konten</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'bentuk_konten', '... (Bentuk Konten)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Periode</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'periode', '... (Periode Kerjasama)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Imbalan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'imbalan', '... (Imbalan/Fee)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Ketentuan teknis seperti jadwal unggah, materi yang perlu disampaikan, dan pengiriman produk dapat kami diskusikan lebih lanjut. Apabila Anda berminat, silakan menghubungi kami melalui nomor ${account?.telephone ?? ''} atau email ${account?.email ?? ''}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini kami sampaikan. Kami berharap dapat bekerja sama dengan Anda. Atas perhatiannya, kami ucapkan terima kasih.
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
