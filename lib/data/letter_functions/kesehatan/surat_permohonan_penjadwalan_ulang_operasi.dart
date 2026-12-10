import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPenjadwalanUlangOperasiVariables = [
  LetterVariable(key: 'nama_dokter', label: 'Nama Dokter Penanggung Jawab'),
  LetterVariable(key: 'nama_rumah_sakit', label: 'Nama Rumah Sakit'),
  LetterVariable(key: 'nomor_rekam_medis', label: 'Nomor Rekam Medis'),
  LetterVariable(key: 'jenis_tindakan', label: 'Jenis Operasi/Tindakan'),
  LetterVariable(
      key: 'jadwal_semula',
      label: 'Jadwal Semula',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Penjadwalan Ulang',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'jadwal_usulan',
      label: 'Usulan Jadwal Baru',
      type: LetterVariableType.dateWithDay),
];

String suratPermohonanPenjadwalanUlangOperasi(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_dokter', '... (Nama Dokter Penanggung Jawab)')}
      <br>
      ${fillVar(vars, 'nama_rumah_sakit', '... (Nama Rumah Sakit)')}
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
            <td style="white-space: nowrap">No. Rekam Medis</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_rekam_medis', '... (Nomor Rekam Medis)')}</td>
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
      Dengan ini mengajukan permohonan penjadwalan ulang tindakan ${fillVar(vars, 'jenis_tindakan', '... (Jenis Operasi/Tindakan)')} yang semula dijadwalkan pada hari ${fillVar(vars, 'jadwal_semula', '... (Jadwal Semula)')}. Permohonan ini saya ajukan karena ${fillVar(vars, 'alasan', '... (Alasan Penjadwalan Ulang)')}.
    </p>
    <p style="text-align: justify; ">
      Apabila memungkinkan, saya mohon tindakan tersebut dapat dijadwalkan kembali pada hari ${fillVar(vars, 'jadwal_usulan', '... (Usulan Jadwal Baru)')} atau pada waktu lain yang ditetapkan oleh dokter sesuai pertimbangan medis dan ketersediaan ruang operasi.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya buat. Atas perhatian dan pengertian Bapak/Ibu, saya ucapkan terima kasih.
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
