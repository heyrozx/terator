import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPengajuanKeberatanKeputusanVariables = [
  LetterVariable(
      key: 'nama_tujuan',
      label: 'Pimpinan yang Dituju',
      hint: 'mis. Kepala Dinas Perhubungan Kota'),
  LetterVariable(
      key: 'keputusan',
      label: 'Objek Keberatan',
      hint: 'mis. Surat Keputusan Nomor 12/2026 tentang ...'),
  LetterVariable(
      key: 'tanggal_keputusan',
      label: 'Tanggal Keputusan',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'alasan_keberatan',
      label: 'Alasan Keberatan',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'permohonan',
      label: 'Hal yang Dimohonkan',
      type: LetterVariableType.multiline,
      hint: 'mis. peninjauan kembali dan pembatalan tagihan'),
];

String suratPengajuanKeberatanKeputusan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Pengajuan Keberatan</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_tujuan', '... (Pimpinan yang Dituju)')}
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
      Dengan ini mengajukan keberatan atas ${fillVar(vars, 'keputusan', '... (Objek Keberatan)')} tertanggal ${fillVar(vars, 'tanggal_keputusan', '... (Tanggal Keputusan)')}.
    </p>
    <p style="text-align: justify; ">
      Adapun alasan keberatan saya adalah sebagai berikut: ${fillVar(vars, 'alasan_keberatan', '... (Alasan Keberatan)')}.
    </p>
    <p style="text-align: justify; ">
      Berdasarkan alasan tersebut, saya memohon kepada Bapak/Ibu untuk ${fillVar(vars, 'permohonan', '... (Hal yang Dimohonkan)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama surat ini saya lampirkan:
    </p>
    <ul>
      <li>Fotokopi KTP</li>
      <li>Salinan keputusan atau tagihan yang diajukan keberatan</li>
      <li>Dokumen pendukung lainnya</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat keberatan ini saya sampaikan dengan sebenar-benarnya. Atas perhatian dan tindak lanjut Bapak/Ibu, saya ucapkan terima kasih.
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
