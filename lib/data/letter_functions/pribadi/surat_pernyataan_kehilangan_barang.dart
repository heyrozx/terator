import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanKehilanganBarangVariables = [
  LetterVariable(key: 'nik', label: 'NIK'),
  LetterVariable(key: 'pekerjaan', label: 'Pekerjaan'),
  LetterVariable(
      key: 'barang_hilang',
      label: 'Barang/Dokumen yang Hilang',
      hint: 'mis. KTP / Buku Tabungan / Kartu ATM'),
  LetterVariable(
      key: 'ciri_barang',
      label: 'Keterangan/Ciri Barang',
      type: LetterVariableType.multiline,
      hint: 'mis. nomor dokumen, atas nama, warna'),
  LetterVariable(
      key: 'tanggal_kehilangan',
      label: 'Tanggal Kehilangan',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'lokasi_kehilangan',
      label: 'Lokasi Kehilangan',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'kronologi',
      label: 'Kronologi Singkat',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan Surat',
      hint: 'mis. pengurusan penggantian KTP di Disdukcapil'),
];

String suratPernyataanKehilanganBarang(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN KEHILANGAN</b>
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
            <td style="white-space: nowrap">Jenis Kelamin</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.gender ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan', '... (Pekerjaan)')}</td>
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
      Dengan ini menyatakan dengan sesungguhnya bahwa saya telah kehilangan:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap; vertical-align:top;">Barang/Dokumen</td>
            <td style="vertical-align:top;">:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'barang_hilang', '... (Barang/Dokumen yang Hilang)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap; vertical-align:top;">Keterangan</td>
            <td style="vertical-align:top;">:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'ciri_barang', '... (Keterangan/Ciri Barang)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap; vertical-align:top;">Hari/Tanggal</td>
            <td style="vertical-align:top;">:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_kehilangan', '... (Tanggal Kehilangan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap; vertical-align:top;">Lokasi</td>
            <td style="vertical-align:top;">:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'lokasi_kehilangan', '... (Lokasi Kehilangan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adapun kronologi kehilangan tersebut adalah sebagai berikut: ${fillVar(vars, 'kronologi', '... (Kronologi Singkat)')}.
    </p>
    <p style="text-align: justify; ">
      Saya telah berusaha mencari barang/dokumen tersebut namun tidak berhasil menemukannya. Apabila di kemudian hari barang/dokumen tersebut ditemukan, saya bersedia menyerahkannya kepada instansi yang berwenang dan tidak akan menyalahgunakannya. Segala akibat hukum yang timbul dari keterangan yang tidak benar dalam surat ini menjadi tanggung jawab saya sepenuhnya.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini saya buat dengan sebenar-benarnya untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan Surat)')}.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Yang menyatakan,</span>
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
