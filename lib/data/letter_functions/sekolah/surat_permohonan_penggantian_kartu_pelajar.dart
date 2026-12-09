import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPenggantianKartuPelajarVariables = [
  LetterVariable(
      key: 'nama_pejabat',
      label: 'Nama Pejabat yang Dituju',
      hint: 'mis. Kepala Sekolah/Kepala Bagian Akademik'),
  LetterVariable(
      key: 'jenis_kartu',
      label: 'Jenis Kartu',
      type: LetterVariableType.choice,
      options: ['Kartu Pelajar', 'Kartu Tanda Mahasiswa (KTM)']),
  LetterVariable(
      key: 'penyebab',
      label: 'Penyebab Penggantian',
      type: LetterVariableType.choice,
      options: ['hilang', 'rusak', 'terdapat kesalahan data']),
  LetterVariable(
      key: 'kronologi',
      label: 'Keterangan/Kronologi',
      type: LetterVariableType.multiline,
      hint: 'mis. Hilang bersama dompet di angkutan umum pada 2 Desember 2026'),
];

String suratPermohonanPenggantianKartuPelajar(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Penggantian ${fillVar(vars, 'jenis_kartu', '... (Jenis Kartu)')}</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pejabat', '... (Nama Pejabat yang Dituju)')}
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
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIS/NIM</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationNumber ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Kelas/Semester</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationClass ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jurusan/Program Studi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationStudyProgram ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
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
      Dengan ini mengajukan permohonan penerbitan ${fillVar(vars, 'jenis_kartu', '... (Jenis Kartu)')} pengganti karena kartu saya ${fillVar(vars, 'penyebab', '... (Penyebab Penggantian)')}. Adapun keterangan kejadiannya adalah sebagai berikut: ${fillVar(vars, 'kronologi', '... (Keterangan/Kronologi)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai kelengkapan, bersama surat ini saya lampirkan pas foto terbaru, fotokopi kartu identitas, dan surat keterangan kehilangan dari kepolisian (apabila kartu hilang) atau kartu lama (apabila kartu rusak/terdapat kesalahan data). Saya bersedia menanggung biaya penerbitan kartu sesuai ketentuan yang berlaku.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan bantuan Bapak/Ibu, saya ucapkan terima kasih.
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
