import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPengunduranDiriOrganisasiVariables = [
  LetterVariable(
      key: 'jabatan_penerima',
      label: 'Jabatan Penerima',
      hint: 'mis. Ketua Umum'),
  LetterVariable(
      key: 'nama_organisasi',
      label: 'Nama Organisasi',
      hint: 'mis. Karang Taruna Tunas Muda'),
  LetterVariable(
      key: 'jabatan_saat_ini', label: 'Jabatan/Status di Organisasi'),
  LetterVariable(
      key: 'tanggal_berlaku',
      label: 'Berlaku Mulai Tanggal',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Pengunduran Diri',
      type: LetterVariableType.multiline),
];

String suratPengunduranDiriOrganisasi(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Pengunduran Diri dari Keanggotaan</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'jabatan_penerima', '... (Jabatan Penerima)')}
      <br>
      ${fillVar(vars, 'nama_organisasi', '... (Nama Organisasi)')}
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
            <td style="white-space: nowrap">Jabatan/Status</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jabatan_saat_ini', '... (Jabatan/Status di Organisasi)')}</td>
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
      Melalui surat ini, saya bermaksud mengajukan pengunduran diri dari keanggotaan dan jabatan saya di ${fillVar(vars, 'nama_organisasi', '... (Nama Organisasi)')}, terhitung mulai tanggal ${fillVar(vars, 'tanggal_berlaku', '... (Berlaku Mulai Tanggal)')}.
    </p>
    <p style="text-align: justify; ">
      Keputusan ini saya ambil dengan pertimbangan ${fillVar(vars, 'alasan', '... (Alasan Pengunduran Diri)')}. Saya akan menyelesaikan serah terima tugas, dokumen, dan inventaris organisasi yang masih berada dalam tanggung jawab saya sebelum tanggal tersebut.
    </p>
    <p style="text-align: justify; ">
      Saya mengucapkan terima kasih atas kesempatan, kepercayaan, dan pengalaman berharga yang telah saya peroleh selama menjadi bagian dari organisasi ini. Saya juga memohon maaf apabila selama ini terdapat kekurangan dan kesalahan dalam menjalankan tugas.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pengunduran diri ini saya sampaikan. Atas perhatian dan pengertiannya, saya ucapkan terima kasih.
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
