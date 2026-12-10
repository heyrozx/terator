import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanKesediaanMenjadiRelawanVariables = [
  LetterVariable(
      key: 'nama_kegiatan',
      label: 'Nama Kegiatan/Program',
      hint: 'mis. Program Tanggap Bencana Banjir'),
  LetterVariable(
      key: 'penyelenggara',
      label: 'Penyelenggara',
      hint: 'mis. Palang Merah Indonesia Cabang Kota Bandung'),
  LetterVariable(
      key: 'bidang_tugas',
      label: 'Bidang Tugas',
      hint: 'mis. logistik, dokumentasi, dapur umum'),
  LetterVariable(
      key: 'periode',
      label: 'Periode Kegiatan',
      hint: 'mis. 1 Januari s.d. 31 Maret 2027'),
];

String suratPernyataanKesediaanMenjadiRelawan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN KESEDIAAN MENJADI RELAWAN</b>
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
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Telepon</td>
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
      Dengan ini menyatakan bersedia menjadi relawan dalam kegiatan ${fillVar(vars, 'nama_kegiatan', '... (Nama Kegiatan/Program)')} yang diselenggarakan oleh ${fillVar(vars, 'penyelenggara', '... (Penyelenggara)')} pada bidang tugas ${fillVar(vars, 'bidang_tugas', '... (Bidang Tugas)')}, selama periode ${fillVar(vars, 'periode', '... (Periode Kegiatan)')}.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, saya menyatakan bahwa:
    </p>
    <ul>
      <li>Saya menjadi relawan atas kemauan sendiri dan tidak menuntut upah atau imbalan dalam bentuk apa pun.</li>
      <li>Saya bersedia mematuhi peraturan, arahan, dan tata tertib yang ditetapkan oleh penyelenggara.</li>
      <li>Saya akan menjaga nama baik penyelenggara serta tidak menggunakan kegiatan ini untuk kepentingan pribadi.</li>
      <li>Saya akan menjaga keselamatan diri dan mengikuti prosedur keselamatan selama bertugas.</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini saya buat dengan sebenar-benarnya dalam keadaan sadar dan tanpa paksaan dari pihak manapun, untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Yang menyatakan,</span>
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
