import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanGantiRugiVariables = [
  LetterVariable(key: 'nik', label: 'NIK'),
  LetterVariable(
      key: 'nama_pihak_dirugikan', label: 'Nama Pihak yang Dirugikan'),
  LetterVariable(
      key: 'alamat_pihak_dirugikan',
      label: 'Alamat Pihak yang Dirugikan',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'tanggal_kejadian',
      label: 'Tanggal Kejadian',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'uraian_kejadian',
      label: 'Uraian Kejadian',
      type: LetterVariableType.multiline,
      hint: 'mis. menyerempet sepeda motor di Jl. Margonda'),
  LetterVariable(
      key: 'bentuk_kerugian',
      label: 'Bentuk Kerugian',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'nominal_ganti_rugi',
      label: 'Nominal Ganti Rugi',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'cara_pembayaran',
      label: 'Cara Pembayaran',
      type: LetterVariableType.choice,
      options: ['tunai sekaligus', 'transfer sekaligus', 'diangsur']),
  LetterVariable(
      key: 'batas_pembayaran',
      label: 'Batas Waktu Pembayaran',
      type: LetterVariableType.date),
];

String suratPernyataanGantiRugi(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN GANTI RUGI</b>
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
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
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
      Selanjutnya disebut <b>Pihak Pertama</b>, dengan ini menyatakan bertanggung jawab atas kerugian yang dialami oleh:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_pihak_dirugikan', '... (Nama Pihak yang Dirugikan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_pihak_dirugikan', '... (Alamat Pihak yang Dirugikan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut <b>Pihak Kedua</b>, akibat kejadian pada tanggal ${fillVar(vars, 'tanggal_kejadian', '... (Tanggal Kejadian)')}, yaitu ${fillVar(vars, 'uraian_kejadian', '... (Uraian Kejadian)')}, yang mengakibatkan ${fillVar(vars, 'bentuk_kerugian', '... (Bentuk Kerugian)')}.
    </p>
    <p style="text-align: justify; ">
      Atas kejadian tersebut, saya bersedia memberikan ganti rugi kepada Pihak Kedua sebesar ${fillVar(vars, 'nominal_ganti_rugi', 'Rp ... (Nominal Ganti Rugi)', prefix: 'Rp ')} yang akan dibayarkan secara ${fillVar(vars, 'cara_pembayaran', '... (Cara Pembayaran)')} paling lambat tanggal ${fillVar(vars, 'batas_pembayaran', '... (Batas Waktu Pembayaran)')}.
    </p>
    <p style="text-align: justify; ">
      Apabila saya tidak memenuhi kewajiban tersebut sesuai waktu yang telah disepakati, saya bersedia diselesaikan sesuai dengan ketentuan hukum yang berlaku. Dengan dipenuhinya ganti rugi ini, permasalahan di antara kedua belah pihak dianggap selesai secara kekeluargaan.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini saya buat dengan sebenar-benarnya dalam keadaan sadar dan tanpa paksaan dari pihak manapun.
    </p>
    <p><br></p>
    <p style="text-align: center;">
      ${account?.letterCityWritten ?? ''}, $dateNow2
    </p>
    <table border="0" style="width:100%">
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Pihak Kedua,</span>
            <br><br><br><br><br>
            <p>
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_pihak_dirugikan', '... (Nama Pihak yang Dirugikan)')} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Pihak Pertama,</span>
            <br>
            ${img ?? '<br><br><br><br><br>'}
            <p>
              <span style="white-space: nowrap">( ${account?.name ?? ''} )</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
