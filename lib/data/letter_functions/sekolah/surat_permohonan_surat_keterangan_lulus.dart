import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanSuratKeteranganLulusVariables = [
  LetterVariable(key: 'nama_kepala_sekolah', label: 'Nama Kepala Sekolah'),
  LetterVariable(
      key: 'tahun_pelajaran', label: 'Tahun Pelajaran', hint: 'mis. 2025/2026'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      type: LetterVariableType.multiline,
      hint: 'mis. Pendaftaran perguruan tinggi/melamar pekerjaan'),
  LetterVariable(
      key: 'jumlah_rangkap',
      label: 'Jumlah Rangkap',
      type: LetterVariableType.number),
];

String suratPermohonanSuratKeteranganLulus(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Surat Keterangan Lulus</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_kepala_sekolah', '... (Nama Kepala Sekolah)')}
      <br>
      Kepala ${account?.educationInstitution ?? ''}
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
            <td style="white-space: nowrap">NIS</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationNumber ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Kelas</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationClass ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nama Orang Tua/Wali</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.parentName ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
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
      Dengan ini mengajukan permohonan penerbitan Surat Keterangan Lulus (SKL) dari ${account?.educationInstitution ?? ''} Tahun Pelajaran ${fillVar(vars, 'tahun_pelajaran', '... (Tahun Pelajaran)')} sebanyak ${fillVar(vars, 'jumlah_rangkap', '... (Jumlah)')} rangkap. Surat keterangan tersebut akan saya pergunakan untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan)')}, sambil menunggu ijazah asli diterbitkan.
    </p>
    <p style="text-align: justify; ">
      Sebagai kelengkapan, bersama surat ini saya lampirkan fotokopi rapor semester terakhir dan pas foto terbaru. Saya bersedia memenuhi persyaratan administrasi lain yang ditetapkan oleh sekolah.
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
              <span style="white-space: nowrap">NIS. ${account?.educationNumber ?? ''}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
