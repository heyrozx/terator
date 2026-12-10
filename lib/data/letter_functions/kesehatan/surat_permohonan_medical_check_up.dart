import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanMedicalCheckUpVariables = [
  LetterVariable(
      key: 'nama_fasilitas_kesehatan', label: 'Nama Rumah Sakit/Klinik'),
  LetterVariable(
      key: 'jenis_pemeriksaan',
      label: 'Jenis Pemeriksaan',
      type: LetterVariableType.multiline,
      hint: 'mis. pemeriksaan fisik, darah lengkap, rontgen dada'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      hint: 'mis. persyaratan melamar kerja / pendaftaran kuliah'),
  LetterVariable(
      key: 'tanggal_pemeriksaan',
      label: 'Tanggal Pemeriksaan',
      type: LetterVariableType.dateWithDay),
];

String suratPermohonanMedicalCheckUp(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Bagian Pelayanan Medical Check Up
      <br>
      ${fillVar(vars, 'nama_fasilitas_kesehatan', '... (Nama Rumah Sakit/Klinik)')}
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
            <td style="white-space: nowrap">Tempat / Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jenis Kelamin</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.gender ?? ''}</td>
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
      Dengan ini mengajukan permohonan untuk menjalani pemeriksaan kesehatan menyeluruh (medical check up) di ${fillVar(vars, 'nama_fasilitas_kesehatan', '... (Nama Rumah Sakit/Klinik)')} pada hari ${fillVar(vars, 'tanggal_pemeriksaan', '... (Tanggal Pemeriksaan)')}. Pemeriksaan yang saya perlukan meliputi ${fillVar(vars, 'jenis_pemeriksaan', '... (Jenis Pemeriksaan)')}.
    </p>
    <p style="text-align: justify; ">
      Hasil pemeriksaan tersebut akan saya gunakan untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan)')}. Oleh karena itu, saya mohon agar hasil pemeriksaan dapat diterbitkan dalam bentuk surat keterangan resmi dari dokter pemeriksa.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya buat. Atas perhatian dan kerja samanya, saya ucapkan terima kasih.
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
