import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanDamaiVariables = [
  LetterVariable(key: 'nik_pihak_pertama', label: 'NIK Pihak Pertama'),
  LetterVariable(
      key: 'pekerjaan_pihak_pertama', label: 'Pekerjaan Pihak Pertama'),
  LetterVariable(key: 'nama_pihak_kedua', label: 'Nama Pihak Kedua'),
  LetterVariable(key: 'nik_pihak_kedua', label: 'NIK Pihak Kedua'),
  LetterVariable(key: 'pekerjaan_pihak_kedua', label: 'Pekerjaan Pihak Kedua'),
  LetterVariable(
      key: 'alamat_pihak_kedua',
      label: 'Alamat Pihak Kedua',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'tanggal_kejadian',
      label: 'Tanggal Kejadian',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'permasalahan',
      label: 'Uraian Permasalahan',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'kesepakatan',
      label: 'Isi Kesepakatan',
      type: LetterVariableType.multiline,
      hint: 'mis. Pihak Pertama menanggung biaya perbaikan'),
  LetterVariable(key: 'nama_saksi_1', label: 'Nama Saksi 1'),
  LetterVariable(key: 'nama_saksi_2', label: 'Nama Saksi 2'),
];

String suratPernyataanDamai(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN DAMAI</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Kami yang bertanda tangan di bawah ini:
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
            <td style="width: 100%">${fillVar(vars, 'nik_pihak_pertama', '... (NIK Pihak Pertama)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan_pihak_pertama', '... (Pekerjaan Pihak Pertama)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>Pihak Pertama</b>.
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_pihak_kedua', '... (Nama Pihak Kedua)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_pihak_kedua', '... (NIK Pihak Kedua)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan_pihak_kedua', '... (Pekerjaan Pihak Kedua)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_pihak_kedua', '... (Alamat Pihak Kedua)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>Pihak Kedua</b>.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan permasalahan yang terjadi pada tanggal ${fillVar(vars, 'tanggal_kejadian', '... (Tanggal Kejadian)')}, yaitu ${fillVar(vars, 'permasalahan', '... (Uraian Permasalahan)')}, kedua belah pihak telah bermusyawarah dan sepakat untuk menyelesaikan permasalahan tersebut secara kekeluargaan dengan ketentuan sebagai berikut:
    </p>
    <ul>
      <li style="text-align: justify; ">${fillVar(vars, 'kesepakatan', '... (Isi Kesepakatan)')}.</li>
      <li style="text-align: justify; ">Kedua belah pihak saling memaafkan dan tidak akan saling menuntut, baik secara pidana maupun perdata, di kemudian hari atas permasalahan tersebut.</li>
      <li style="text-align: justify; ">Apabila salah satu pihak mengingkari kesepakatan ini, pihak yang dirugikan berhak menempuh jalur hukum sesuai ketentuan yang berlaku.</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat pernyataan damai ini kami buat dengan sebenar-benarnya dalam keadaan sadar, sehat jasmani dan rohani, serta tanpa paksaan dari pihak manapun, disaksikan oleh para saksi di bawah ini.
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
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_pihak_kedua', '... (Nama Pihak Kedua)')} )</span>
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
    <p style="text-align: center;">Saksi-saksi:</p>
    <table border="0" style="width:100%">
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Saksi I,</span>
            <br><br><br><br><br>
            <p>
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_saksi_1', '... (Nama Saksi 1)')} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Saksi II,</span>
            <br><br><br><br><br>
            <p>
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_saksi_2', '... (Nama Saksi 2)')} )</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
