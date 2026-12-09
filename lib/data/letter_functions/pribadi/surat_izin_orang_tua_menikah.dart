import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratIzinOrangTuaMenikahVariables = [
  LetterVariable(key: 'nik_orang_tua', label: 'NIK Orang Tua/Wali'),
  LetterVariable(
      key: 'tempat_tgl_lahir_orang_tua',
      label: 'Tempat/Tgl. Lahir Orang Tua/Wali'),
  LetterVariable(key: 'pekerjaan_orang_tua', label: 'Pekerjaan Orang Tua/Wali'),
  LetterVariable(
      key: 'hubungan',
      label: 'Hubungan dengan Anak',
      type: LetterVariableType.choice,
      options: ['Ayah Kandung', 'Ibu Kandung', 'Wali']),
  LetterVariable(key: 'nama_calon', label: 'Nama Calon Pasangan'),
  LetterVariable(
      key: 'tempat_tgl_lahir_calon', label: 'Tempat/Tgl. Lahir Calon Pasangan'),
  LetterVariable(key: 'pekerjaan_calon', label: 'Pekerjaan Calon Pasangan'),
  LetterVariable(
      key: 'alamat_calon',
      label: 'Alamat Calon Pasangan',
      type: LetterVariableType.multiline),
];

String suratIzinOrangTuaMenikah(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT IZIN ORANG TUA UNTUK MENIKAH</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Yang bertanda tangan di bawah ini:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.parentName ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_orang_tua', '... (NIK Orang Tua/Wali)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tempat_tgl_lahir_orang_tua', '... (Tempat/Tgl. Lahir Orang Tua/Wali)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan_orang_tua', '... (Pekerjaan Orang Tua/Wali)')}</td>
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
      Adalah ${fillVar(vars, 'hubungan', '... (Hubungan dengan Anak)')} dari:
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
            <td style="white-space: nowrap">Jenis Kelamin</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.gender ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Agama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.religion ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Status</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.maritalStatus ?? ''}</td>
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
      Dengan ini memberikan izin dan restu kepada anak saya tersebut di atas untuk melangsungkan pernikahan dengan:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_calon', '... (Nama Calon Pasangan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tempat_tgl_lahir_calon', '... (Tempat/Tgl. Lahir Calon Pasangan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan_calon', '... (Pekerjaan Calon Pasangan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_calon', '... (Alamat Calon Pasangan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Izin ini saya berikan dengan penuh kesadaran dan tanpa paksaan dari pihak manapun, sebagai salah satu persyaratan pendaftaran pernikahan di Kantor Urusan Agama (KUA) atau Kantor Catatan Sipil.
    </p>
    <p style="text-align: justify; ">
      Demikian surat izin ini saya buat dengan sebenar-benarnya untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <p style="text-align: center;">
      ${account?.letterCityWritten ?? ''}, $dateNow2
    </p>
    <table border="0" style="width:100%">
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Anak yang diberi izin,</span>
            <br>
            ${img ?? '<br><br><br><br><br>'}
            <p>
              <span style="white-space: nowrap">( ${account?.name ?? ''} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Yang memberi izin,</span>
            <br><br><br><br><br>
            <p>
              <span style="white-space: nowrap">( ${account?.parentName ?? ''} )</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
