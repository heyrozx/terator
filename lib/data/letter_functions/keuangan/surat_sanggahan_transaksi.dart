import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratSanggahanTransaksiVariables = [
  LetterVariable(key: 'nama_bank', label: 'Nama Bank/Penerbit Kartu'),
  LetterVariable(key: 'nomor_rekening', label: 'Nomor Rekening/Kartu'),
  LetterVariable(
      key: 'tanggal_transaksi',
      label: 'Tanggal Transaksi',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'nominal_transaksi',
      label: 'Nominal Transaksi',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'keterangan_transaksi',
      label: 'Keterangan Transaksi',
      hint: 'mis. Pembelian online di merchant ABC'),
  LetterVariable(
      key: 'kronologi', label: 'Kronologi', type: LetterVariableType.multiline),
];

String suratSanggahanTransaksi(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Pimpinan ${fillVar(vars, 'nama_bank', '... (Nama Bank/Penerbit Kartu)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Sanggahan Transaksi</b></p>
    <p><br></p>
    <p style="text-align: justify; ">
      Dengan Hormat,
    </p>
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
            <td style="white-space: nowrap">No. Rekening/Kartu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_rekening', '... (Nomor Rekening/Kartu)')}</td>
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
      Dengan ini menyampaikan sanggahan atas transaksi yang tercatat pada rekening/kartu saya dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Tanggal Transaksi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_transaksi', '... (Tanggal Transaksi)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nominal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nominal_transaksi', 'Rp ... (Nominal Transaksi)', prefix: 'Rp ')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Keterangan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'keterangan_transaksi', '... (Keterangan Transaksi)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Saya menyatakan tidak pernah melakukan maupun memberikan kuasa kepada pihak lain untuk melakukan transaksi tersebut. Adapun kronologinya adalah sebagai berikut: ${fillVar(vars, 'kronologi', '... (Kronologi)')}
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, saya memohon agar pihak bank dapat:
    </p>
    <ul>
      <li style="text-align: justify; ">Melakukan penelusuran dan investigasi atas transaksi tersebut;</li>
      <li style="text-align: justify; ">Mengembalikan dana sebesar nominal transaksi ke rekening/kartu saya apabila terbukti transaksi tersebut tidak sah;</li>
      <li style="text-align: justify; ">Mengambil langkah pengamanan yang diperlukan atas rekening/kartu saya.</li>
    </ul>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama surat ini saya lampirkan fotokopi KTP serta bukti mutasi rekening atau lembar tagihan yang memuat transaksi tersebut.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan kerja sama Bapak/Ibu, saya ucapkan terima kasih.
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
