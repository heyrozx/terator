import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratGaransiProdukVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Perusahaan Anda'),
  LetterVariable(key: 'nama_pembeli', label: 'Nama Pembeli'),
  LetterVariable(
      key: 'alamat_pembeli',
      label: 'Alamat Pembeli',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nama_produk', label: 'Nama Produk'),
  LetterVariable(key: 'tipe_produk', label: 'Tipe/Nomor Seri Produk'),
  LetterVariable(
      key: 'tanggal_pembelian',
      label: 'Tanggal Pembelian',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'masa_garansi',
      label: 'Masa Garansi',
      hint: 'mis. 12 (dua belas) bulan'),
  LetterVariable(
      key: 'tanggal_berakhir',
      label: 'Tanggal Berakhir Garansi',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'cakupan_garansi',
      label: 'Cakupan Garansi',
      type: LetterVariableType.multiline,
      hint: 'mis. kerusakan mesin dan komponen bawaan pabrik'),
];

String suratGaransiProduk(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT GARANSI PRODUK</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Nomor: ${fillVar(vars, 'nomor_surat', '... (Nomor Surat)')}
    </p>
    <p style="text-align: justify; ">
      Yang bertanda tangan di bawah ini, ${account?.name ?? ''} selaku perwakilan dari ${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan Anda)')}, alamat ${account?.address ?? ''}, dengan ini memberikan jaminan (garansi) atas produk yang telah dibeli oleh:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama Pembeli</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_pembeli', '... (Nama Pembeli)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_pembeli', '... (Alamat Pembeli)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      dengan rincian produk sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama Produk</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_produk', '... (Nama Produk)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tipe/Nomor Seri</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tipe_produk', '... (Tipe/Nomor Seri Produk)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tanggal Pembelian</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_pembelian', '... (Tanggal Pembelian)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Masa Garansi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'masa_garansi', '... (Masa Garansi)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Berlaku Sampai</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_berakhir', '... (Tanggal Berakhir Garansi)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Garansi ini mencakup ${fillVar(vars, 'cakupan_garansi', '... (Cakupan Garansi)')}. Selama masa garansi, kami akan melakukan perbaikan atau penggantian tanpa biaya atas kerusakan yang termasuk dalam cakupan tersebut.
    </p>
    <p style="text-align: justify; ">
      Garansi tidak berlaku apabila kerusakan disebabkan oleh kesalahan pemakaian, bencana alam, jatuh atau terbentur, terkena cairan, atau produk telah dibongkar dan diperbaiki oleh pihak lain. Untuk mengajukan klaim, pembeli wajib menunjukkan surat garansi ini beserta bukti pembelian.
    </p>
    <p style="text-align: justify; ">
      Demikian surat garansi ini dibuat untuk dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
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
