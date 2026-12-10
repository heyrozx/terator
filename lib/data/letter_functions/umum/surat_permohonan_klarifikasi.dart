import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanKlarifikasiVariables = [
  LetterVariable(
      key: 'nama_tujuan',
      label: 'Pimpinan yang Dituju',
      hint: 'mis. Kepala Kantor Cabang PT Sejahtera'),
  LetterVariable(
      key: 'pokok_masalah',
      label: 'Pokok Permasalahan',
      type: LetterVariableType.multiline,
      hint: 'mis. tagihan ganda pada rekening bulan Oktober'),
  LetterVariable(
      key: 'tanggal_kejadian',
      label: 'Tanggal Kejadian',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'jangka_waktu',
      label: 'Jangka Waktu Tanggapan',
      type: LetterVariableType.number,
      hint: 'Jumlah hari kerja, mis. 7'),
];

String suratPermohonanKlarifikasi(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Permohonan Klarifikasi</b>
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
          <tr>
            <td style="white-space: nowrap">Email</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.email ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Bersama surat ini, saya bermaksud memohon klarifikasi atau penjelasan resmi mengenai ${fillVar(vars, 'pokok_masalah', '... (Pokok Permasalahan)')} yang terjadi pada tanggal ${fillVar(vars, 'tanggal_kejadian', '... (Tanggal Kejadian)')}.
    </p>
    <p style="text-align: justify; ">
      Hal tersebut perlu saya sampaikan karena berkaitan langsung dengan kepentingan saya dan sampai saat ini saya belum memperoleh penjelasan yang memadai. Oleh karena itu, saya mohon agar Bapak/Ibu dapat memberikan penjelasan tertulis beserta langkah penyelesaiannya.
    </p>
    <p style="text-align: justify; ">
      Saya berharap dapat menerima tanggapan dalam waktu ${fillVar(vars, 'jangka_waktu', '... (Jangka Waktu Tanggapan)', suffix: ' hari kerja')} sejak surat ini diterima, melalui alamat, nomor telepon, atau email yang tercantum di atas.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan tanggapan Bapak/Ibu, saya ucapkan terima kasih.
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
