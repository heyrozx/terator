import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanMenanggungBiayaPerawatanVariables = [
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(key: 'pekerjaan', label: 'Pekerjaan'),
  LetterVariable(
      key: 'hubungan_dengan_pasien',
      label: 'Hubungan dengan Pasien',
      hint: 'mis. Pasien sendiri / Suami / Anak kandung'),
  LetterVariable(key: 'nama_pasien', label: 'Nama Pasien'),
  LetterVariable(
      key: 'umur_pasien',
      label: 'Umur Pasien (Tahun)',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'alamat_pasien',
      label: 'Alamat Pasien',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nama_rumah_sakit', label: 'Nama Rumah Sakit'),
  LetterVariable(
      key: 'status_pembayaran',
      label: 'Status Pembayaran',
      type: LetterVariableType.choice,
      options: [
        'pasien umum (biaya mandiri)',
        'pasien asuransi swasta',
        'pasien BPJS dengan naik kelas perawatan'
      ]),
  LetterVariable(
      key: 'uang_jaminan',
      label: 'Uang Jaminan/Deposit',
      type: LetterVariableType.currency),
];

String suratPernyataanMenanggungBiayaPerawatan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN PENANGGUNG BIAYA PERAWATAN</b>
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
            <td style="white-space: nowrap">Hubungan dengan Pasien</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan_dengan_pasien', '... (Hubungan dengan Pasien)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selaku penanggung jawab dari pasien:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama Pasien</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_pasien', '... (Nama Pasien)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Umur</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'umur_pasien', '... (Umur Pasien (Tahun))')} tahun</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_pasien', '... (Alamat Pasien)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini menyatakan bersedia menjadi penanggung jawab dan menanggung seluruh biaya perawatan serta pengobatan pasien tersebut selama dirawat di ${fillVar(vars, 'nama_rumah_sakit', '... (Nama Rumah Sakit)')} sebagai ${fillVar(vars, 'status_pembayaran', '... (Status Pembayaran)')}.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, saya bersedia untuk:
    </p>
    <ul>
      <li style="text-align: justify; ">Membayar uang jaminan/deposit perawatan sebesar ${fillVar(vars, 'uang_jaminan', 'Rp ... (Uang Jaminan/Deposit)', prefix: 'Rp ')} apabila diminta oleh pihak rumah sakit.</li>
      <li style="text-align: justify; ">Melunasi seluruh biaya perawatan dan pengobatan selambat-lambatnya pada saat pasien diizinkan pulang.</li>
      <li style="text-align: justify; ">Mematuhi seluruh peraturan dan tata tertib yang berlaku di rumah sakit.</li>
    </ul>
    <p style="text-align: justify; ">
      Apabila di kemudian hari saya tidak memenuhi pernyataan ini, saya bersedia diselesaikan sesuai dengan ketentuan dan hukum yang berlaku.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini saya buat dengan sebenar-benarnya, dalam keadaan sadar dan tanpa paksaan dari pihak manapun.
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
