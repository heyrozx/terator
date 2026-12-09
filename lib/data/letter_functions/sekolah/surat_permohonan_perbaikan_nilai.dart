import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPerbaikanNilaiVariables = [
  LetterVariable(
      key: 'nama_dosen',
      label: 'Nama Dosen Pengampu',
      hint: 'mis. Ir. Bambang Hartono, M.T.'),
  LetterVariable(key: 'mata_kuliah', label: 'Mata Kuliah'),
  LetterVariable(key: 'kelas', label: 'Kelas Perkuliahan', hint: 'mis. TI-3A'),
  LetterVariable(
      key: 'tahun_akademik',
      label: 'Tahun Akademik',
      hint: 'mis. Semester Genap 2025/2026'),
  LetterVariable(
      key: 'nilai_tercantum', label: 'Nilai yang Tercantum', hint: 'mis. D'),
  LetterVariable(
      key: 'jenis_perbaikan',
      label: 'Jenis Permohonan',
      type: LetterVariableType.choice,
      options: [
        'peninjauan ulang nilai',
        'koreksi kesalahan input nilai',
        'kesempatan perbaikan nilai (remedial)'
      ]),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Permohonan',
      type: LetterVariableType.multiline,
      hint: 'mis. Nilai tugas besar belum tercatat di sistem akademik'),
];

String suratPermohonanPerbaikanNilai(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Perbaikan Nilai</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_dosen', '... (Nama Dosen Pengampu)')}
      <br>
      Dosen Pengampu Mata Kuliah ${fillVar(vars, 'mata_kuliah', '... (Mata Kuliah)')}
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
            <td style="white-space: nowrap">Program Studi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationStudyProgram ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Kelas</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'kelas', '... (Kelas Perkuliahan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Telp</td>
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
      Dengan ini mengajukan permohonan ${fillVar(vars, 'jenis_perbaikan', '... (Jenis Permohonan)')} untuk mata kuliah ${fillVar(vars, 'mata_kuliah', '... (Mata Kuliah)')} pada ${fillVar(vars, 'tahun_akademik', '... (Tahun Akademik)')}. Nilai yang saat ini tercantum dalam Kartu Hasil Studi saya adalah ${fillVar(vars, 'nilai_tercantum', '... (Nilai yang Tercantum)')}.
    </p>
    <p style="text-align: justify; ">
      Adapun alasan permohonan ini adalah ${fillVar(vars, 'alasan', '... (Alasan Permohonan)')}. Sebagai bahan pertimbangan, bersama surat ini saya lampirkan Kartu Hasil Studi serta bukti pendukung berupa salinan tugas dan lembar jawaban yang relevan.
    </p>
    <p style="text-align: justify; ">
      Saya bersedia mengikuti seluruh ketentuan dan tugas tambahan yang Bapak/Ibu tetapkan sesuai peraturan akademik yang berlaku. Demikian surat permohonan ini saya sampaikan. Atas perhatian dan kebijaksanaan Bapak/Ibu, saya ucapkan terima kasih.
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
