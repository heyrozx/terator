import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratJalanPengirimanBarangVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Perusahaan Anda'),
  LetterVariable(key: 'nama_penerima', label: 'Nama Penerima/Perusahaan'),
  LetterVariable(
      key: 'alamat_penerima',
      label: 'Alamat Pengiriman',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nomor_pesanan', label: 'Nomor Pesanan/PO'),
  LetterVariable(key: 'nama_pengemudi', label: 'Nama Pengemudi/Kurir'),
  LetterVariable(key: 'nomor_kendaraan', label: 'Nomor Kendaraan'),
];

String suratJalanPengirimanBarang(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT JALAN</b>
    </p>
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
            <td style="white-space: nowrap">Tanggal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">$dateNow2</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pengirim</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan Anda)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat Pengirim</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor PO</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_pesanan', '... (Nomor Pesanan/PO)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Kepada Yth.
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Penerima</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_penerima', '... (Nama Penerima/Perusahaan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_penerima', '... (Alamat Pengiriman)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Bersama surat jalan ini, kami kirimkan barang-barang sebagai berikut:
    </p>
    <table border="1" style="width:100%">
      <tbody>
        <tr>
          <td><b>No</b></td>
          <td style="width: 100%"><b>Nama Barang</b></td>
          <td style="white-space: nowrap"><b>Jumlah</b></td>
          <td><b>Keterangan</b></td>
        </tr>
        <tr>
          <td>1</td>
          <td><b>... (Nama Barang)</b></td>
          <td><b>... (Jumlah)</b></td>
          <td><b>... (Keterangan)</b></td>
        </tr>
        <tr>
          <td>2</td>
          <td><b>... (Nama Barang)</b></td>
          <td><b>... (Jumlah)</b></td>
          <td><b>... (Keterangan)</b></td>
        </tr>
        <tr>
          <td>3</td>
          <td><b>... (Nama Barang)</b></td>
          <td><b>... (Jumlah)</b></td>
          <td><b>... (Keterangan)</b></td>
        </tr>
      </tbody>
    </table>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Pengemudi/Kurir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_pengemudi', '... (Nama Pengemudi/Kurir)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Kendaraan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_kendaraan', '... (Nomor Kendaraan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Mohon barang diperiksa saat diterima. Keluhan atas jumlah atau kondisi barang harap dicatat pada surat jalan ini sebelum ditandatangani oleh penerima.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <br>
            <span style="white-space: nowrap">Penerima,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Pengirim,</span>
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
              <span style="white-space: nowrap">(............................)</span>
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
