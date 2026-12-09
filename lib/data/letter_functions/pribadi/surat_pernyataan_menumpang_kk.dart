import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanMenumpangKkVariables = [
  LetterVariable(key: 'nik', label: 'NIK Kepala Keluarga'),
  LetterVariable(key: 'nomor_kk', label: 'Nomor Kartu Keluarga'),
  LetterVariable(key: 'nama_anggota', label: 'Nama yang Menumpang'),
  LetterVariable(key: 'nik_anggota', label: 'NIK yang Menumpang'),
  LetterVariable(
      key: 'tempat_tgl_lahir_anggota',
      label: 'Tempat/Tgl. Lahir yang Menumpang'),
  LetterVariable(
      key: 'hubungan_keluarga',
      label: 'Hubungan dengan Kepala Keluarga',
      hint: 'mis. Keponakan / Famili Lain'),
  LetterVariable(
      key: 'alamat_asal',
      label: 'Alamat Asal',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Menumpang',
      type: LetterVariableType.multiline,
      hint: 'mis. bekerja dan berdomisili di wilayah ini'),
];

String suratPernyataanMenumpangKk(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN BERSEDIA MENERIMA ANGGOTA KELUARGA MENUMPANG KK</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Saya yang bertanda tangan di bawah ini selaku Kepala Keluarga:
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
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK Kepala Keluarga)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor KK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_kk', '... (Nomor Kartu Keluarga)')}</td>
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
      Dengan ini menyatakan bersedia menerima dan mencantumkan dalam Kartu Keluarga saya, orang tersebut di bawah ini:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_anggota', '... (Nama yang Menumpang)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_anggota', '... (NIK yang Menumpang)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tempat_tgl_lahir_anggota', '... (Tempat/Tgl. Lahir yang Menumpang)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Hubungan Keluarga</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan_keluarga', '... (Hubungan dengan Kepala Keluarga)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat Asal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_asal', '... (Alamat Asal)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Untuk menumpang dalam Kartu Keluarga saya dengan alasan ${fillVar(vars, 'alasan', '... (Alasan Menumpang)')}.
    </p>
    <p style="text-align: justify; ">
      Saya menyatakan bahwa data yang saya sampaikan adalah benar, dan saya bersedia bertanggung jawab atas segala akibat hukum yang timbul apabila di kemudian hari ditemukan keterangan yang tidak benar.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini saya buat dengan sebenar-benarnya untuk melengkapi persyaratan perubahan Kartu Keluarga di Dinas Kependudukan dan Pencatatan Sipil.
    </p>
    <p><br></p>
    <p style="text-align: center;">
      ${account?.letterCityWritten ?? ''}, $dateNow2
    </p>
    <table border="0" style="width:100%">
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Yang menumpang,</span>
            <br><br><br><br><br>
            <p>
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_anggota', '... (Nama yang Menumpang)')} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Kepala Keluarga,</span>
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
