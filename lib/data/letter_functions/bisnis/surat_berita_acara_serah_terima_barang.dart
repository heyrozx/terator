import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratBeritaAcaraSerahTerimaBarangVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Berita Acara'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari/Tanggal Serah Terima',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'jabatan_penyerah',
      label: 'Jabatan/Perusahaan Anda',
      hint: 'mis. Pemilik CV Maju Jaya'),
  LetterVariable(key: 'nama_penerima', label: 'Nama Penerima'),
  LetterVariable(
      key: 'jabatan_penerima',
      label: 'Jabatan/Perusahaan Penerima',
      hint: 'mis. Kepala Gudang PT Sentosa'),
  LetterVariable(
      key: 'alamat_penerima',
      label: 'Alamat Penerima',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'dasar_serah_terima',
      label: 'Dasar Serah Terima',
      hint: 'mis. Purchase Order No. 045/PO/2026'),
  LetterVariable(
      key: 'lokasi_serah_terima',
      label: 'Lokasi Serah Terima',
      type: LetterVariableType.multiline),
];

String suratBeritaAcaraSerahTerimaBarang(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>BERITA ACARA SERAH TERIMA BARANG</b>
      <br>
      Nomor: ${fillVar(vars, 'nomor_surat', '... (Nomor Berita Acara)')}
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Pada hari ini, ${fillVar(vars, 'hari_tanggal', '... (Hari/Tanggal Serah Terima)')}, bertempat di ${fillVar(vars, 'lokasi_serah_terima', '... (Lokasi Serah Terima)')}, yang bertanda tangan di bawah ini:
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
            <td style="white-space: nowrap">Jabatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jabatan_penyerah', '... (Jabatan/Perusahaan Anda)')}</td>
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
      Selanjutnya disebut <b>PIHAK PERTAMA</b> (Yang Menyerahkan), dan:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_penerima', '... (Nama Penerima)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jabatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jabatan_penerima', '... (Jabatan/Perusahaan Penerima)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_penerima', '... (Alamat Penerima)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut <b>PIHAK KEDUA</b> (Yang Menerima).
    </p>
    <p style="text-align: justify; ">
      Berdasarkan ${fillVar(vars, 'dasar_serah_terima', '... (Dasar Serah Terima)')}, PIHAK PERTAMA telah menyerahkan kepada PIHAK KEDUA, dan PIHAK KEDUA telah menerima dari PIHAK PERTAMA, barang-barang dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="1" style="width:100%">
        <tbody>
          <tr>
            <td style="text-align: center;"><b>No</b></td>
            <td style="text-align: center;"><b>Nama Barang</b></td>
            <td style="text-align: center;"><b>Jumlah</b></td>
            <td style="text-align: center;"><b>Kondisi</b></td>
            <td style="text-align: center;"><b>Keterangan</b></td>
          </tr>
          <tr>
            <td style="text-align: center;">1</td>
            <td><b>... (Nama Barang)</b></td>
            <td style="text-align: center;"><b>...</b></td>
            <td style="text-align: center;">Baik</td>
            <td><b>...</b></td>
          </tr>
          <tr>
            <td style="text-align: center;">2</td>
            <td><b>... (Nama Barang)</b></td>
            <td style="text-align: center;"><b>...</b></td>
            <td style="text-align: center;">Baik</td>
            <td><b>...</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      PIHAK KEDUA telah memeriksa barang-barang tersebut dan menyatakan barang diterima dalam jumlah yang sesuai dan kondisi sebagaimana tercantum di atas. Terhitung sejak berita acara ini ditandatangani, tanggung jawab atas barang tersebut beralih dari PIHAK PERTAMA kepada PIHAK KEDUA.
    </p>
    <p style="text-align: justify; ">
      Demikian berita acara serah terima ini dibuat dalam rangkap dua untuk dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <br>
            <span style="white-space: nowrap">Yang Menerima,</span>
            <br>
            <span style="white-space: nowrap">Pihak Kedua</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Yang Menyerahkan,</span>
            <br>
            <span style="white-space: nowrap">Pihak Pertama</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            ${img == null ? '<br><br><br><br><br>' : ''}
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? ''}
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${fillVar(vars, 'nama_penerima', '... (Nama Penerima)')}</span>
            </p>
          </td>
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
