import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKeteranganKepemilikanRumahVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'rt_rw', label: 'RT/RW', hint: 'mis. RT 05 / RW 01'),
  LetterVariable(key: 'desa_kelurahan', label: 'Desa/Kelurahan'),
  LetterVariable(key: 'kecamatan', label: 'Kecamatan'),
  LetterVariable(key: 'nik', label: 'NIK'),
  LetterVariable(key: 'pekerjaan', label: 'Pekerjaan'),
  LetterVariable(
      key: 'alamat_rumah',
      label: 'Alamat Rumah',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'luas_tanah',
      label: 'Luas Tanah',
      type: LetterVariableType.number,
      hint: 'dalam meter persegi'),
  LetterVariable(
      key: 'luas_bangunan',
      label: 'Luas Bangunan',
      type: LetterVariableType.number,
      hint: 'dalam meter persegi'),
  LetterVariable(
      key: 'bukti_kepemilikan',
      label: 'Bukti Kepemilikan',
      hint: 'mis. SHM No. 1234 / Akta Jual Beli / Girik'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      hint: 'mis. Pengajuan kredit bank / Persyaratan administrasi'),
  LetterVariable(key: 'nama_ketua_rt', label: 'Nama Ketua RT'),
];

String suratKeteranganKepemilikanRumah(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT KETERANGAN KEPEMILIKAN RUMAH</b>
      <br>
      Nomor: ${fillVar(vars, 'nomor_surat', '... (Nomor Surat)')}
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Yang bertanda tangan di bawah ini, Ketua ${fillVar(vars, 'rt_rw', '... (RT/RW)')} Desa/Kelurahan ${fillVar(vars, 'desa_kelurahan', '... (Desa/Kelurahan)')}, Kecamatan ${fillVar(vars, 'kecamatan', '... (Kecamatan)')}, dengan ini menerangkan bahwa:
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
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan', '... (Pekerjaan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adalah benar warga kami yang memiliki sebuah rumah tinggal dengan keterangan sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Alamat Rumah</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_rumah', '... (Alamat Rumah)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Luas Tanah</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'luas_tanah', '... (Luas Tanah)', suffix: ' m²')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Luas Bangunan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'luas_bangunan', '... (Luas Bangunan)', suffix: ' m²')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Bukti Kepemilikan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'bukti_kepemilikan', '... (Bukti Kepemilikan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sepanjang pengetahuan kami, rumah tersebut benar milik yang bersangkutan, ditempati sendiri, dan tidak sedang dalam sengketa dengan pihak mana pun. Surat keterangan ini diberikan untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan)')}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat keterangan ini dibuat dengan sebenarnya untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <br>
            <span style="white-space: nowrap">Pemohon,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Ketua ${fillVar(vars, 'rt_rw', '... (RT/RW)')},</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? '<br><br><br><br><br>'}
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            ${img == null ? '<br><br><br><br><br>' : ''}
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${account?.name ?? ''}</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${fillVar(vars, 'nama_ketua_rt', '... (Nama Ketua RT)')}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
