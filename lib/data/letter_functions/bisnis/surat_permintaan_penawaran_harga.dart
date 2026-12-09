import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermintaanPenawaranHargaVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'nama_penerima', label: 'Nama Vendor/Perusahaan'),
  LetterVariable(
      key: 'alamat_penerima',
      label: 'Alamat Vendor',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Perusahaan Anda'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan Pengadaan',
      hint: 'mis. kebutuhan operasional kantor'),
  LetterVariable(
      key: 'alamat_pengiriman',
      label: 'Alamat Pengiriman',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'batas_waktu',
      label: 'Batas Waktu Penawaran',
      type: LetterVariableType.date),
];

String suratPermintaanPenawaranHarga(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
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
            <td style="white-space: nowrap">Perihal</td>
            <td>:&nbsp</td>
            <td style="width: 100%"><b>Permintaan Penawaran Harga</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_penerima', '... (Nama Vendor/Perusahaan)')}
      <br>
      di ${fillVar(vars, 'alamat_penerima', '... (Alamat Vendor)')}
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Dalam rangka memenuhi ${fillVar(vars, 'keperluan', '... (Keperluan Pengadaan)')}, ${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan Anda)')} bermaksud melakukan pengadaan barang/jasa sebagai berikut:
    </p>
    <p>
      <table border="1" style="width:100%">
        <tbody>
          <tr>
            <td style="text-align: center;"><b>No</b></td>
            <td style="text-align: center;"><b>Nama Barang/Jasa</b></td>
            <td style="text-align: center;"><b>Spesifikasi</b></td>
            <td style="text-align: center;"><b>Jumlah</b></td>
          </tr>
          <tr>
            <td style="text-align: center;">1</td>
            <td><b>... (Nama Barang)</b></td>
            <td><b>... (Spesifikasi)</b></td>
            <td style="text-align: center;"><b>...</b></td>
          </tr>
          <tr>
            <td style="text-align: center;">2</td>
            <td><b>... (Nama Barang)</b></td>
            <td><b>... (Spesifikasi)</b></td>
            <td style="text-align: center;"><b>...</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, kami mengharapkan Bapak/Ibu dapat mengirimkan surat penawaran harga yang memuat:
    </p>
    <ul>
      <li>Harga satuan dan harga total, termasuk keterangan pajak;</li>
      <li>Biaya pengiriman ke alamat ${fillVar(vars, 'alamat_pengiriman', '... (Alamat Pengiriman)')};</li>
      <li>Jangka waktu pengiriman sejak pesanan diterima;</li>
      <li>Syarat dan cara pembayaran;</li>
      <li>Masa garansi dan layanan purnajual (apabila ada);</li>
      <li>Masa berlaku penawaran.</li>
    </ul>
    <p style="text-align: justify; ">
      Surat penawaran kami harapkan sudah kami terima paling lambat tanggal ${fillVar(vars, 'batas_waktu', '... (Batas Waktu Penawaran)')} melalui email ${account?.email ?? ''} atau nomor ${account?.telephone ?? ''}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permintaan penawaran harga ini kami sampaikan. Atas perhatian dan kerja sama Bapak/Ibu, kami ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Hormat kami,</span>
            <br>
            <span style="white-space: nowrap">${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan Anda)')}</span>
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
