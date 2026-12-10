import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanKonversiNilaiMbkmVariables = [
  LetterVariable(key: 'nama_kaprodi', label: 'Nama Ketua Program Studi'),
  LetterVariable(
      key: 'nama_program',
      label: 'Nama Program',
      hint: 'mis. Magang dan Studi Independen Bersertifikat/Kampus Mengajar'),
  LetterVariable(key: 'mitra_penyelenggara', label: 'Mitra Penyelenggara'),
  LetterVariable(
      key: 'periode_kegiatan',
      label: 'Periode Kegiatan',
      hint: 'mis. Februari - Juni 2026'),
  LetterVariable(
      key: 'jumlah_sks',
      label: 'Jumlah SKS yang Diajukan',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'daftar_mata_kuliah',
      label: 'Mata Kuliah yang Dikonversi',
      type: LetterVariableType.multiline),
];

String suratPermohonanKonversiNilaiMbkm(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Konversi Nilai MBKM</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_kaprodi', '... (Nama Ketua Program Studi)')}
      <br>
      Ketua Program Studi ${account?.educationStudyProgram ?? ''}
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
            <td style="white-space: nowrap">Semester</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationClass ?? ''}</td>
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
            <td style="white-space: nowrap">No. Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan konversi nilai atas kegiatan Merdeka Belajar Kampus Merdeka (MBKM) yang telah saya ikuti, dengan keterangan sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Program</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_program', '... (Nama Program)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Mitra</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'mitra_penyelenggara', '... (Mitra Penyelenggara)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Periode</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'periode_kegiatan', '... (Periode Kegiatan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">SKS Diajukan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_sks', '... (Jumlah SKS)')} SKS</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adapun mata kuliah yang saya ajukan untuk dikonversi adalah ${fillVar(vars, 'daftar_mata_kuliah', '... (Mata Kuliah yang Dikonversi)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama surat ini saya lampirkan sertifikat keikutsertaan, transkrip atau lembar penilaian dari mitra, serta laporan akhir kegiatan. Saya bersedia mengikuti proses verifikasi dan ketentuan konversi yang berlaku di program studi.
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
              <br>
              <span style="white-space: nowrap">NIM. ${account?.educationNumber ?? ''}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
