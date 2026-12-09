import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanKeringananBiayaRumahSakitVariables = [
  LetterVariable(key: 'nama_rumah_sakit', label: 'Nama Rumah Sakit'),
  LetterVariable(
      key: 'hubungan_dengan_pasien',
      label: 'Hubungan dengan Pasien',
      hint: 'mis. Pasien sendiri / Suami / Anak kandung'),
  LetterVariable(key: 'nama_pasien', label: 'Nama Pasien'),
  LetterVariable(key: 'nomor_rekam_medis', label: 'Nomor Rekam Medis'),
  LetterVariable(
      key: 'tanggal_masuk',
      label: 'Tanggal Masuk',
      type: LetterVariableType.date),
  LetterVariable(key: 'diagnosis', label: 'Diagnosis/Penyakit'),
  LetterVariable(
      key: 'total_biaya',
      label: 'Total Biaya Perawatan',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'kemampuan_bayar',
      label: 'Kemampuan Bayar',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'kondisi_ekonomi',
      label: 'Kondisi Ekonomi Keluarga',
      type: LetterVariableType.multiline,
      hint:
          'mis. Saya bekerja sebagai buruh harian dengan penghasilan tidak tetap'),
];

String suratPermohonanKeringananBiayaRumahSakit(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Direktur ${fillVar(vars, 'nama_rumah_sakit', '... (Nama Rumah Sakit)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Keringanan Biaya Perawatan</b></p>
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
      Selaku pasien/keluarga dari pasien:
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
            <td style="white-space: nowrap">No. Rekam Medis</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_rekam_medis', '... (Nomor Rekam Medis)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tanggal Masuk</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_masuk', '... (Tanggal Masuk)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Diagnosis</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'diagnosis', '... (Diagnosis/Penyakit)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan keringanan biaya perawatan pasien tersebut di atas. Berdasarkan rincian tagihan, total biaya perawatan yang harus dibayarkan adalah sebesar ${fillVar(vars, 'total_biaya', 'Rp ... (Total Biaya Perawatan)', prefix: 'Rp ')}, sedangkan kemampuan kami saat ini hanya sebesar ${fillVar(vars, 'kemampuan_bayar', 'Rp ... (Kemampuan Bayar)', prefix: 'Rp ')}.
    </p>
    <p style="text-align: justify; ">
      Hal ini dikarenakan kondisi ekonomi keluarga kami yang terbatas, yaitu ${fillVar(vars, 'kondisi_ekonomi', '... (Kondisi Ekonomi Keluarga)')}. Oleh karena itu, kami memohon kebijaksanaan Bapak/Ibu Direktur untuk memberikan potongan biaya atau kesempatan membayar sisa tagihan secara bertahap.
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama ini kami lampirkan:
    </p>
    <ul>
      <li style="text-align: justify; ">Fotokopi KTP dan Kartu Keluarga</li>
      <li style="text-align: justify; ">Surat Keterangan Tidak Mampu (SKTM) dari kelurahan/desa</li>
      <li style="text-align: justify; ">Rincian tagihan biaya perawatan</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan kebijaksanaan Bapak/Ibu, saya ucapkan terima kasih.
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
