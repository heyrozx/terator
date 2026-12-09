import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanLegalisirIjazahVariables = [
  LetterVariable(
      key: 'kepala_sekolah_pimpinan',
      label: 'Kepala Sekolah/Pimpinan Kampus',
      hint: 'mis. Kepala SMA Negeri 1 Bandung'),
  LetterVariable(
      key: 'tahun_lulus',
      label: 'Tahun Lulus',
      type: LetterVariableType.number),
  LetterVariable(key: 'nomor_ijazah', label: 'Nomor Ijazah'),
  LetterVariable(
      key: 'dokumen_dilegalisir',
      label: 'Dokumen yang Dilegalisir',
      hint: 'mis. Ijazah dan Transkrip Nilai/SKHUN'),
  LetterVariable(
      key: 'jumlah_rangkap',
      label: 'Jumlah Rangkap',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      type: LetterVariableType.multiline,
      hint: 'mis. Melamar Pekerjaan/Mendaftar Kuliah/Pendaftaran CPNS'),
];

String suratPermohonanLegalisirIjazah(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Legalisir Ijazah</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'kepala_sekolah_pimpinan', '... (Kepala Sekolah/Pimpinan Kampus)')}
      <br>
      ${account?.educationInstitution ?? ''}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan hormat,</p>
    <p style="text-align: justify; ">
      Saya yang bertanda tangan di bawah ini, alumni ${account?.educationInstitution ?? ''}:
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
            <td style="white-space: nowrap">Jurusan/Program Studi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationStudyProgram ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tahun Lulus</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tahun_lulus', '... (Tahun Lulus)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Ijazah</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_ijazah', '... (Nomor Ijazah)')}</td>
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
      Dengan ini mengajukan permohonan legalisir ${fillVar(vars, 'dokumen_dilegalisir', '... (Dokumen yang Dilegalisir, mis. Ijazah dan Transkrip Nilai)')} sebanyak ${fillVar(vars, 'jumlah_rangkap', '... (Jumlah Rangkap)')} rangkap. Legalisir tersebut akan saya gunakan untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama surat ini saya lampirkan fotokopi dokumen yang akan dilegalisir beserta dokumen aslinya untuk diperiksa kesesuaiannya.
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
