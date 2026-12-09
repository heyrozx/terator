import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanSuratRekomendasiVariables = [
  LetterVariable(
      key: 'nama_dosen',
      label: 'Nama Dosen',
      hint: 'mis. Dr. Budi Santoso, M.T.'),
  LetterVariable(
      key: 'jabatan_dosen',
      label: 'Jabatan Dosen',
      hint: 'mis. Dosen Pembimbing Akademik/Ketua Program Studi'),
  LetterVariable(
      key: 'semester', label: 'Semester', type: LetterVariableType.number),
  LetterVariable(key: 'ipk', label: 'IPK Terakhir', hint: 'mis. 3,65'),
  LetterVariable(
      key: 'tujuan_rekomendasi',
      label: 'Tujuan Rekomendasi',
      hint:
          'mis. Pendaftaran Beasiswa LPDP/Program Pertukaran Pelajar/Studi S2'),
  LetterVariable(
      key: 'penyelenggara',
      label: 'Lembaga Penyelenggara',
      hint: 'mis. Kementerian Keuangan RI'),
  LetterVariable(
      key: 'batas_waktu',
      label: 'Batas Waktu Pendaftaran',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'prestasi_pengalaman',
      label: 'Prestasi/Pengalaman Pendukung',
      type: LetterVariableType.multiline,
      hint:
          'mis. Juara 2 Lomba Karya Tulis Ilmiah Nasional, Asisten Laboratorium'),
];

String suratPermohonanSuratRekomendasi(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Surat Rekomendasi</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_dosen', '... (Nama Dosen)')}
      <br>
      ${fillVar(vars, 'jabatan_dosen', '... (Jabatan Dosen)')}
      <br>
      ${account?.educationFaculty ?? ''} ${account?.educationInstitution ?? ''}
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
            <td style="width: 100%">${fillVar(vars, 'semester', '... (Semester)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">IPK Terakhir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'ipk', '... (IPK Terakhir)')}</td>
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
      Dengan ini memohon kesediaan Bapak/Ibu untuk memberikan surat rekomendasi sebagai salah satu persyaratan ${fillVar(vars, 'tujuan_rekomendasi', '... (Tujuan Rekomendasi)')} yang diselenggarakan oleh ${fillVar(vars, 'penyelenggara', '... (Lembaga Penyelenggara)')}. Batas waktu pengumpulan berkas pendaftaran adalah tanggal ${fillVar(vars, 'batas_waktu', '... (Batas Waktu Pendaftaran)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, berikut prestasi dan pengalaman yang pernah saya peroleh selama menempuh studi: ${fillVar(vars, 'prestasi_pengalaman', '... (Prestasi/Pengalaman Pendukung)')}. Bersama surat ini saya lampirkan pula daftar riwayat hidup dan transkrip nilai terakhir.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian, waktu, dan kesediaan Bapak/Ibu, saya ucapkan terima kasih.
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
