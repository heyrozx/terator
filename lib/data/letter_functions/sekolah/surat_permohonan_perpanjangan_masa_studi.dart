import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPerpanjanganMasaStudiVariables = [
  LetterVariable(
      key: 'nama_pimpinan',
      label: 'Nama Rektor/Dekan',
      hint: 'mis. Dekan Fakultas Ekonomi dan Bisnis'),
  LetterVariable(
      key: 'semester',
      label: 'Semester Saat Ini',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'angkatan',
      label: 'Tahun Angkatan',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'sks_lulus',
      label: 'Jumlah SKS yang Telah Lulus',
      type: LetterVariableType.number),
  LetterVariable(key: 'ipk', label: 'IPK Terakhir', hint: 'mis. 3,12'),
  LetterVariable(
      key: 'lama_perpanjangan',
      label: 'Lama Perpanjangan',
      hint: 'mis. 1 (satu) semester'),
  LetterVariable(
      key: 'tahun_akademik',
      label: 'Tahun Akademik',
      hint: 'mis. Semester Genap 2026/2027'),
  LetterVariable(
      key: 'sisa_kewajiban',
      label: 'Sisa Kewajiban Akademik',
      type: LetterVariableType.multiline,
      hint: 'mis. Penyelesaian Skripsi Bab IV-V dan Sidang Akhir'),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Perpanjangan',
      type: LetterVariableType.multiline,
      hint: 'mis. Penelitian Tertunda karena Izin Lokasi/Kondisi Kesehatan'),
];

String suratPermohonanPerpanjanganMasaStudi(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Perpanjangan Masa Studi</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pimpinan', '... (Nama Rektor/Dekan)')}
      <br>
      ${account?.educationInstitution ?? ''}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan hormat,</p>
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
            <td style="white-space: nowrap">NIM</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationNumber ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Fakultas</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationFaculty ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Program Studi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationStudyProgram ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Semester</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'semester', '... (Semester Saat Ini)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Angkatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'angkatan', '... (Tahun Angkatan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">SKS Lulus</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'sks_lulus', '... (Jumlah SKS yang Telah Lulus)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">IPK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'ipk', '... (IPK Terakhir)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Telp</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan perpanjangan masa studi selama ${fillVar(vars, 'lama_perpanjangan', '... (Lama Perpanjangan)')} pada ${fillVar(vars, 'tahun_akademik', '... (Tahun Akademik)')}, mengingat batas maksimal masa studi saya akan segera berakhir.
    </p>
    <p style="text-align: justify; ">
      Adapun alasan permohonan perpanjangan ini adalah ${fillVar(vars, 'alasan', '... (Alasan Perpanjangan)')}. Kewajiban akademik yang masih harus saya selesaikan adalah ${fillVar(vars, 'sisa_kewajiban', '... (Sisa Kewajiban Akademik)')}.
    </p>
    <p style="text-align: justify; ">
      Saya berjanji akan memanfaatkan waktu perpanjangan tersebut dengan sebaik-baiknya untuk menyelesaikan studi, serta bersedia menerima segala konsekuensi sesuai peraturan akademik yang berlaku apabila tidak dapat menyelesaikan studi dalam waktu yang diberikan. Bersama surat ini saya lampirkan transkrip nilai sementara dan surat keterangan dari dosen pembimbing.
    </p>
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
              <span style="white-space: nowrap">( ${account?.name ?? ''} )</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
