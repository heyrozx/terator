import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKuasaAhliWarisVariables = [
  LetterVariable(key: 'nik', label: 'NIK Pemberi Kuasa'),
  LetterVariable(
      key: 'hubungan_pemberi_kuasa',
      label: 'Hubungan Pemberi Kuasa dengan Pewaris',
      hint: 'mis. Anak Kandung'),
  LetterVariable(key: 'nama_penerima_kuasa', label: 'Nama Penerima Kuasa'),
  LetterVariable(key: 'nik_penerima_kuasa', label: 'NIK Penerima Kuasa'),
  LetterVariable(
      key: 'hubungan_penerima_kuasa',
      label: 'Hubungan Penerima Kuasa dengan Pewaris',
      hint: 'mis. Istri'),
  LetterVariable(
      key: 'alamat_penerima_kuasa',
      label: 'Alamat Penerima Kuasa',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nama_pewaris', label: 'Nama Almarhum/Almarhumah'),
  LetterVariable(
      key: 'tanggal_meninggal',
      label: 'Tanggal Meninggal Dunia',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'urusan_warisan',
      label: 'Urusan yang Dikuasakan',
      type: LetterVariableType.multiline,
      hint: 'mis. pencairan tabungan dan penutupan rekening'),
  LetterVariable(
      key: 'nama_instansi',
      label: 'Nama Instansi Tujuan',
      hint: 'mis. Bank BRI Cabang Bandung'),
];

String suratKuasaAhliWaris(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT KUASA AHLI WARIS</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Yang bertanda tangan di bawah ini, selaku <b>Pemberi Kuasa</b>:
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
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK Pemberi Kuasa)')}</td>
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
            <td style="white-space: nowrap">Hubungan dengan Pewaris</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan_pemberi_kuasa', '... (Hubungan dengan Pewaris)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini memberikan kuasa kepada, selaku <b>Penerima Kuasa</b>:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_penerima_kuasa', '... (Nama Penerima Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_penerima_kuasa', '... (NIK Penerima Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_penerima_kuasa', '... (Alamat Penerima Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Hubungan dengan Pewaris</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan_penerima_kuasa', '... (Hubungan dengan Pewaris)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      <b>--------------------------------------- KHUSUS ---------------------------------------</b>
    </p>
    <p style="text-align: justify; ">
      Pemberi Kuasa dan Penerima Kuasa adalah ahli waris yang sah dari almarhum/almarhumah ${fillVar(vars, 'nama_pewaris', '... (Nama Almarhum/Almarhumah)')} yang telah meninggal dunia pada tanggal ${fillVar(vars, 'tanggal_meninggal', '... (Tanggal Meninggal Dunia)')}, sebagaimana tercantum dalam surat keterangan ahli waris.
    </p>
    <p style="text-align: justify; ">
      Untuk dan atas nama Pemberi Kuasa, Penerima Kuasa diberi wewenang mengurus ${fillVar(vars, 'urusan_warisan', '... (Urusan yang Dikuasakan)')} di ${fillVar(vars, 'nama_instansi', '... (Nama Instansi Tujuan)')}, termasuk mengisi dan menandatangani formulir, menyerahkan dokumen, serta menerima dana atau dokumen yang berkaitan dengan urusan tersebut.
    </p>
    <p style="text-align: justify; ">
      Penerima Kuasa wajib membagikan hasil pengurusan tersebut kepada seluruh ahli waris sesuai bagian masing-masing. Segala akibat yang timbul dari penyalahgunaan kuasa ini menjadi tanggung jawab Penerima Kuasa.
    </p>
    <p style="text-align: justify; ">
      Demikian surat kuasa ini dibuat dengan sebenar-benarnya untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <p style="text-align: center;">
      ${account?.letterCityWritten ?? ''}, $dateNow2
    </p>
    <table border="0" style="width:100%">
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Penerima Kuasa,</span>
            <br><br><br><br><br>
            <p>
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_penerima_kuasa', '... (Nama Penerima Kuasa)')} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Pemberi Kuasa,</span>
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
