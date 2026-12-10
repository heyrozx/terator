import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratTaukilWaliNikahVariables = [
  LetterVariable(key: 'nik', label: 'NIK Wali'),
  LetterVariable(
      key: 'hubungan_wali',
      label: 'Hubungan Wali dengan Calon Istri',
      type: LetterVariableType.choice,
      options: ['Ayah Kandung', 'Kakek', 'Saudara Laki-laki Kandung', 'Paman']),
  LetterVariable(key: 'nama_calon_istri', label: 'Nama Calon Istri'),
  LetterVariable(key: 'nama_ayah_calon_istri', label: 'Nama Ayah Calon Istri'),
  LetterVariable(key: 'nama_calon_suami', label: 'Nama Calon Suami'),
  LetterVariable(key: 'nama_ayah_calon_suami', label: 'Nama Ayah Calon Suami'),
  LetterVariable(
      key: 'mahar',
      label: 'Mahar (Mas Kawin)',
      hint: 'mis. Seperangkat alat salat dan emas 10 gram'),
  LetterVariable(
      key: 'nama_penerima_taukil',
      label: 'Nama Penerima Taukil',
      hint: 'mis. Penghulu/Kepala KUA'),
  LetterVariable(
      key: 'jabatan_penerima_taukil',
      label: 'Jabatan Penerima Taukil',
      hint: 'mis. Penghulu KUA Kecamatan Coblong'),
  LetterVariable(
      key: 'tanggal_akad',
      label: 'Tanggal Akad Nikah',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'tempat_akad',
      label: 'Tempat Akad Nikah',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'nama_saksi_1', label: 'Nama Saksi 1'),
  LetterVariable(key: 'nama_saksi_2', label: 'Nama Saksi 2'),
];

String suratTaukilWaliNikah(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT TAUKIL WALI NIKAH</b>
    </p>
    <p><br></p>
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
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK Wali)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Agama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.religion ?? ''}</td>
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
      adalah wali nasab dengan hubungan sebagai ${fillVar(vars, 'hubungan_wali', '... (Hubungan Wali dengan Calon Istri)')} dari calon mempelai wanita bernama ${fillVar(vars, 'nama_calon_istri', '... (Nama Calon Istri)')} binti ${fillVar(vars, 'nama_ayah_calon_istri', '... (Nama Ayah Calon Istri)')}.
    </p>
    <p style="text-align: justify; ">
      Dengan ini saya mewakilkan (taukil) hak kewalian saya kepada ${fillVar(vars, 'nama_penerima_taukil', '... (Nama Penerima Taukil)')}, ${fillVar(vars, 'jabatan_penerima_taukil', '... (Jabatan Penerima Taukil)')}, untuk menikahkan calon mempelai wanita tersebut dengan seorang laki-laki bernama ${fillVar(vars, 'nama_calon_suami', '... (Nama Calon Suami)')} bin ${fillVar(vars, 'nama_ayah_calon_suami', '... (Nama Ayah Calon Suami)')}, dengan mahar berupa ${fillVar(vars, 'mahar', '... (Mahar)')} dibayar tunai.
    </p>
    <p style="text-align: justify; ">
      Akad nikah akan dilaksanakan pada hari/tanggal ${fillVar(vars, 'tanggal_akad', '... (Tanggal Akad Nikah)')} bertempat di ${fillVar(vars, 'tempat_akad', '... (Tempat Akad Nikah)')}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat taukil wali nikah ini saya buat dengan sebenar-benarnya, dalam keadaan sadar dan tanpa paksaan dari pihak manapun, disaksikan oleh para saksi di bawah ini.
    </p>
    <p><br></p>
    <p style="text-align: center;">
      ${account?.letterCityWritten ?? ''}, $dateNow2
    </p>
    <table border="0" style="width:100%">
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Yang Menerima Taukil,</span>
            <br><br><br><br><br>
            <p>
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_penerima_taukil', '... (Nama Penerima Taukil)')} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Wali yang Mewakilkan,</span>
            <br>
            ${img ?? '<br><br><br><br><br>'}
            <p>
              <span style="white-space: nowrap">( ${account?.name ?? ''} )</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <p style="text-align: center;">Saksi-saksi:</p>
    <table border="0" style="width:100%">
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Saksi I,</span>
            <br><br><br><br><br>
            <p>
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_saksi_1', '... (Nama Saksi 1)')} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Saksi II,</span>
            <br><br><br><br><br>
            <p>
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_saksi_2', '... (Nama Saksi 2)')} )</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
