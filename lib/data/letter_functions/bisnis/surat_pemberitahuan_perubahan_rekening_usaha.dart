import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPemberitahuanPerubahanRekeningUsahaVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'nama_penerima', label: 'Nama Pelanggan/Mitra'),
  LetterVariable(
      key: 'alamat_penerima',
      label: 'Alamat Penerima',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nama_usaha', label: 'Nama Usaha/Perusahaan Anda'),
  LetterVariable(key: 'bank_lama', label: 'Nama Bank Lama'),
  LetterVariable(key: 'rekening_lama', label: 'Nomor Rekening Lama'),
  LetterVariable(key: 'bank_baru', label: 'Nama Bank Baru'),
  LetterVariable(key: 'rekening_baru', label: 'Nomor Rekening Baru'),
  LetterVariable(key: 'atas_nama_baru', label: 'Atas Nama Rekening Baru'),
  LetterVariable(
      key: 'tanggal_berlaku',
      label: 'Tanggal Mulai Berlaku',
      type: LetterVariableType.date),
];

String suratPemberitahuanPerubahanRekeningUsaha(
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
            <td style="width: 100%">-</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Perihal</td>
            <td>:&nbsp</td>
            <td style="width: 100%"><b>Pemberitahuan Perubahan Rekening</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_penerima', '... (Nama Pelanggan/Mitra)')}
      <br>
      di ${fillVar(vars, 'alamat_penerima', '... (Alamat Penerima)')}
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Bersama surat ini, kami dari ${fillVar(vars, 'nama_usaha', '... (Nama Usaha/Perusahaan Anda)')} memberitahukan bahwa terhitung mulai tanggal ${fillVar(vars, 'tanggal_berlaku', '... (Tanggal Mulai Berlaku)')}, rekening untuk pembayaran kepada kami mengalami perubahan sebagai berikut:
    </p>
    <p style="text-align: justify; ">
      <b>Rekening lama:</b>
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Bank</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'bank_lama', '... (Nama Bank Lama)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Rekening</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'rekening_lama', '... (Nomor Rekening Lama)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      <b>Rekening baru:</b>
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Bank</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'bank_baru', '... (Nama Bank Baru)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Rekening</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'rekening_baru', '... (Nomor Rekening Baru)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Atas Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'atas_nama_baru', '... (Atas Nama Rekening Baru)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Mulai tanggal tersebut, mohon seluruh pembayaran dilakukan ke rekening baru di atas. Kami tidak bertanggung jawab atas pembayaran yang dikirimkan ke rekening selain yang tercantum dalam surat ini.
    </p>
    <p style="text-align: justify; ">
      Untuk memastikan keaslian pemberitahuan ini, Bapak/Ibu dapat melakukan konfirmasi kepada kami melalui nomor ${account?.telephone ?? ''} atau email ${account?.email ?? ''}.
    </p>
    <p style="text-align: justify; ">
      Demikian pemberitahuan ini kami sampaikan. Atas perhatian dan kerjasama Bapak/Ibu, kami ucapkan terima kasih.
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
