import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanOrangTuaSiswaBaruVariables = [
  LetterVariable(key: 'pekerjaan_orang_tua', label: 'Pekerjaan Orang Tua/Wali'),
  LetterVariable(
      key: 'hubungan',
      label: 'Hubungan dengan Siswa',
      type: LetterVariableType.choice,
      options: ['Ayah', 'Ibu', 'Wali']),
  LetterVariable(
      key: 'tahun_pelajaran', label: 'Tahun Pelajaran', hint: 'mis. 2026/2027'),
];

String suratPernyataanOrangTuaSiswaBaru(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN ORANG TUA/WALI SISWA BARU</b>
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
            <td style="width: 100%">${account?.parentName ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan_orang_tua', '... (Pekerjaan Orang Tua/Wali)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Hubungan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan', '... (Hubungan dengan Siswa)')}</td>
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
      Selaku orang tua/wali dari siswa baru:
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
            <td style="white-space: nowrap">Kelas</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationClass ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Sekolah</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationInstitution ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini menyatakan bahwa anak kami telah diterima sebagai siswa baru di ${account?.educationInstitution ?? ''} pada Tahun Pelajaran ${fillVar(vars, 'tahun_pelajaran', '... (Tahun Pelajaran)')} dan kami sebagai orang tua/wali menyatakan sanggup:
    </p>
    <ul>
      <li>Membimbing dan mengawasi anak kami agar mematuhi tata tertib dan peraturan sekolah yang berlaku;</li>
      <li>Memenuhi kewajiban administrasi dan keuangan sekolah sesuai ketentuan;</li>
      <li>Hadir ke sekolah apabila mendapat panggilan dari pihak sekolah;</li>
      <li>Bekerja sama dengan guru dan wali kelas dalam mendukung kegiatan belajar anak kami;</li>
      <li>Menerima sanksi yang diberikan sekolah apabila anak kami melanggar tata tertib, termasuk dikembalikan kepada orang tua apabila pelanggaran yang dilakukan tergolong berat.</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini kami buat dengan sebenar-benarnya dalam keadaan sadar dan tanpa paksaan dari pihak mana pun, untuk dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Orang Tua/Wali Siswa,</span>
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
