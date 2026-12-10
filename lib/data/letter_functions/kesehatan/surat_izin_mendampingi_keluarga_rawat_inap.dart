import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratIzinMendampingiKeluargaRawatInapVariables = [
  LetterVariable(key: 'nama_pimpinan', label: 'Nama Pimpinan/Atasan'),
  LetterVariable(
      key: 'jabatan', label: 'Jabatan/Bagian', hint: 'mis. Staf Administrasi'),
  LetterVariable(
      key: 'hubungan_keluarga',
      label: 'Hubungan Keluarga',
      hint: 'mis. ibu kandung / istri / anak'),
  LetterVariable(key: 'nama_pasien', label: 'Nama Pasien'),
  LetterVariable(key: 'nama_rumah_sakit', label: 'Nama Rumah Sakit'),
  LetterVariable(
      key: 'jumlah_hari',
      label: 'Jumlah Hari',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'tanggal_mulai',
      label: 'Tanggal Mulai',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_selesai',
      label: 'Tanggal Selesai',
      type: LetterVariableType.date),
];

String suratIzinMendampingiKeluargaRawatInap(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pimpinan', '... (Nama Pimpinan/Atasan)')}
      <br>
      di Tempat
    </p>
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
            <td style="white-space: nowrap">Jabatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jabatan', '... (Jabatan/Bagian)')}</td>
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
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan izin tidak masuk kerja karena harus mendampingi ${fillVar(vars, 'hubungan_keluarga', '... (Hubungan Keluarga)')} saya, ${fillVar(vars, 'nama_pasien', '... (Nama Pasien)')}, yang sedang menjalani rawat inap di ${fillVar(vars, 'nama_rumah_sakit', '... (Nama Rumah Sakit)')}.
    </p>
    <p style="text-align: justify; ">
      Izin ini saya mohonkan selama ${fillVar(vars, 'jumlah_hari', '... (Jumlah Hari)')} hari, terhitung mulai tanggal ${fillVar(vars, 'tanggal_mulai', '... (Tanggal Mulai)')} sampai dengan ${fillVar(vars, 'tanggal_selesai', '... (Tanggal Selesai)')}. Selama izin berlangsung, saya tetap dapat dihubungi melalui nomor telepon di atas dan akan mengatur serah terima pekerjaan agar tidak terganggu.
    </p>
    <p style="text-align: justify; ">
      Sebagai bukti, saya lampirkan surat keterangan rawat inap dari rumah sakit.
    </p>
    <p style="text-align: justify; ">
      Demikian surat izin ini saya buat. Atas perhatian dan kebijaksanaan Bapak/Ibu, saya ucapkan terima kasih.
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
