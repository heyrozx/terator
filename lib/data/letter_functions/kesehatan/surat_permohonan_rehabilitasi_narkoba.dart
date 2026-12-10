import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanRehabilitasiNarkobaVariables = [
  LetterVariable(
      key: 'nama_lembaga',
      label: 'Nama Lembaga Rehabilitasi/IPWL',
      hint: 'mis. BNN Kota / Klinik IPWL'),
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(
      key: 'pemohon_untuk',
      label: 'Permohonan Diajukan Untuk',
      type: LetterVariableType.choice,
      options: ['diri saya sendiri', 'anggota keluarga saya']),
  LetterVariable(key: 'nama_pecandu', label: 'Nama Calon Peserta Rehabilitasi'),
  LetterVariable(
      key: 'jenis_zat',
      label: 'Jenis Zat yang Digunakan',
      hint: 'mis. sabu / ganja'),
  LetterVariable(
      key: 'lama_penggunaan', label: 'Lama Penggunaan', hint: 'mis. 2 tahun'),
];

String suratPermohonanRehabilitasiNarkoba(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Kepala
      <br>
      ${fillVar(vars, 'nama_lembaga', '... (Nama Lembaga Rehabilitasi/IPWL)')}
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
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK)')}</td>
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
      Dengan ini secara sukarela melaporkan diri dan mengajukan permohonan rehabilitasi medis dan/atau sosial untuk ${fillVar(vars, 'pemohon_untuk', '... (Permohonan Diajukan Untuk)')}, atas nama ${fillVar(vars, 'nama_pecandu', '... (Nama Calon Peserta Rehabilitasi)')}, yang telah menggunakan ${fillVar(vars, 'jenis_zat', '... (Jenis Zat yang Digunakan)')} selama kurang lebih ${fillVar(vars, 'lama_penggunaan', '... (Lama Penggunaan)')}.
    </p>
    <p style="text-align: justify; ">
      Permohonan ini diajukan sebagai bentuk wajib lapor sesuai ketentuan peraturan perundang-undangan yang berlaku, dengan harapan dapat memperoleh asesmen serta program pemulihan yang sesuai.
    </p>
    <p style="text-align: justify; ">
      Saya bersedia mengikuti seluruh tahapan asesmen, mematuhi aturan selama program rehabilitasi berlangsung, dan memberikan keterangan yang benar kepada petugas.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya buat dengan sebenar-benarnya. Atas perhatian dan bantuan Bapak/Ibu, saya ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Pemohon,</span>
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
