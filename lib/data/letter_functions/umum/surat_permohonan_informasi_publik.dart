import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanInformasiPublikVariables = [
  LetterVariable(
      key: 'nama_badan_publik',
      label: 'Nama Badan Publik',
      hint: 'mis. Dinas Pekerjaan Umum Kota Bandung'),
  LetterVariable(
      key: 'alamat_badan_publik',
      label: 'Alamat Badan Publik',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nik', label: 'NIK'),
  LetterVariable(key: 'pekerjaan', label: 'Pekerjaan'),
  LetterVariable(
      key: 'rincian_informasi',
      label: 'Rincian Informasi yang Dibutuhkan',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'tujuan_penggunaan',
      label: 'Tujuan Penggunaan Informasi',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'cara_memperoleh',
      label: 'Cara Memperoleh Informasi',
      type: LetterVariableType.choice,
      options: [
        'melihat/membaca/mendengarkan/mencatat',
        'mendapatkan salinan cetak (hardcopy)',
        'mendapatkan salinan elektronik (softcopy)',
      ]),
  LetterVariable(
      key: 'cara_pengiriman',
      label: 'Cara Mendapatkan Salinan',
      type: LetterVariableType.choice,
      options: [
        'mengambil langsung',
        'dikirim melalui pos/kurir',
        'dikirim melalui email',
      ]),
];

String suratPermohonanInformasiPublik(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Permohonan Informasi Publik</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Pejabat Pengelola Informasi dan Dokumentasi (PPID)
      <br>
      ${fillVar(vars, 'nama_badan_publik', '... (Nama Badan Publik)')}
      <br>
      ${fillVar(vars, 'alamat_badan_publik', '... (Alamat Badan Publik)')}
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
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
          <tr>
            <td style="white-space: nowrap">Email</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.email ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Berdasarkan Undang-Undang Nomor 14 Tahun 2008 tentang Keterbukaan Informasi Publik, dengan ini saya mengajukan permohonan informasi publik dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap; vertical-align:top;">Rincian Informasi</td>
            <td style="vertical-align:top;">:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'rincian_informasi', '... (Rincian Informasi yang Dibutuhkan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap; vertical-align:top;">Tujuan Penggunaan</td>
            <td style="vertical-align:top;">:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tujuan_penggunaan', '... (Tujuan Penggunaan Informasi)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap; vertical-align:top;">Cara Memperoleh</td>
            <td style="vertical-align:top;">:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'cara_memperoleh', '... (Cara Memperoleh Informasi)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap; vertical-align:top;">Cara Mendapatkan Salinan</td>
            <td style="vertical-align:top;">:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'cara_pengiriman', '... (Cara Mendapatkan Salinan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Saya menyatakan bahwa informasi yang diperoleh akan digunakan sesuai dengan tujuan yang disebutkan di atas dan sesuai dengan ketentuan peraturan perundang-undangan. Sebagai kelengkapan, bersama surat ini saya lampirkan fotokopi KTP.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan pelayanan Bapak/Ibu, saya ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Pemohon,</span>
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
