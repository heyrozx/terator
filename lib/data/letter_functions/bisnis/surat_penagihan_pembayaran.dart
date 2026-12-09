import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPenagihanPembayaranVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'nama_penerima', label: 'Nama Penerima/Perusahaan'),
  LetterVariable(
      key: 'alamat_penerima',
      label: 'Alamat Penerima',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nomor_invoice', label: 'Nomor Invoice'),
  LetterVariable(
      key: 'tanggal_invoice',
      label: 'Tanggal Invoice',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'keterangan_tagihan',
      label: 'Keterangan Tagihan',
      type: LetterVariableType.multiline,
      hint: 'mis. pengadaan 50 unit kursi kantor'),
  LetterVariable(
      key: 'nominal',
      label: 'Jumlah Tagihan',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'jatuh_tempo',
      label: 'Tanggal Jatuh Tempo',
      type: LetterVariableType.date),
  LetterVariable(key: 'nama_bank', label: 'Nama Bank'),
  LetterVariable(key: 'nomor_rekening', label: 'Nomor Rekening'),
  LetterVariable(key: 'atas_nama_rekening', label: 'Atas Nama Rekening'),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Perusahaan Anda'),
];

String suratPenagihanPembayaran(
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
            <td style="white-space: nowrap">Lampiran</td>
            <td>:&nbsp</td>
            <td style="width: 100%">1 (satu) lembar invoice</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Perihal</td>
            <td>:&nbsp</td>
            <td style="width: 100%"><b>Penagihan Pembayaran</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_penerima', '... (Nama Penerima/Perusahaan)')}
      <br>
      di ${fillVar(vars, 'alamat_penerima', '... (Alamat Penerima)')}
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Sehubungan dengan telah diselesaikannya ${fillVar(vars, 'keterangan_tagihan', '... (Keterangan Tagihan)')} oleh ${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan Anda)')}, bersama surat ini kami sampaikan tagihan pembayaran dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nomor Invoice</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_invoice', '... (Nomor Invoice)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tanggal Invoice</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_invoice', '... (Tanggal Invoice)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jumlah Tagihan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nominal', 'Rp ... (Jumlah Tagihan)', prefix: 'Rp ')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jatuh Tempo</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jatuh_tempo', '... (Tanggal Jatuh Tempo)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Pembayaran dapat dilakukan melalui transfer ke rekening berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Bank</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_bank', '... (Nama Bank)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Rekening</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_rekening', '... (Nomor Rekening)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Atas Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'atas_nama_rekening', '... (Atas Nama Rekening)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Mohon bukti transfer dikirimkan kepada kami melalui nomor ${account?.telephone ?? ''} atau email ${account?.email ?? ''} sebagai konfirmasi pembayaran. Apabila pembayaran telah dilakukan sebelum surat ini diterima, mohon surat ini diabaikan.
    </p>
    <p style="text-align: justify; ">
      Demikian surat penagihan ini kami sampaikan. Atas perhatian dan kerja sama Bapak/Ibu, kami ucapkan terima kasih.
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
