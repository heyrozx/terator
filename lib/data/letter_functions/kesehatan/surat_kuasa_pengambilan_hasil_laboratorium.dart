import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKuasaPengambilanHasilLaboratoriumVariables = [
  LetterVariable(key: 'nama_penerima_kuasa', label: 'Nama Penerima Kuasa'),
  LetterVariable(
      key: 'nik_penerima_kuasa',
      label: 'NIK Penerima Kuasa',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'hubungan',
      label: 'Hubungan dengan Pemberi Kuasa',
      hint: 'mis. Istri / Anak kandung'),
  LetterVariable(
      key: 'alamat_penerima_kuasa',
      label: 'Alamat Penerima Kuasa',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'jenis_pemeriksaan',
      label: 'Jenis Pemeriksaan',
      hint: 'mis. Laboratorium darah / Rontgen thorax / Medical check up'),
  LetterVariable(
      key: 'nomor_registrasi', label: 'Nomor Registrasi/Rekam Medis'),
  LetterVariable(
      key: 'tanggal_pemeriksaan',
      label: 'Tanggal Pemeriksaan',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'nama_fasilitas_kesehatan',
      label: 'Nama Fasilitas Kesehatan',
      hint: 'mis. Laboratorium Klinik Prodia Cabang Depok'),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Tidak Dapat Mengambil Sendiri',
      hint: 'mis. sedang bertugas ke luar kota'),
];

String suratKuasaPengambilanHasilLaboratorium(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT KUASA</b>
      <br>
      Pengambilan Hasil Pemeriksaan Medis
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
            <td style="white-space: nowrap">Tempat / Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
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
      Selanjutnya disebut sebagai <b>PEMBERI KUASA</b>, dengan ini memberikan kuasa kepada:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_penerima_kuasa', '... (Nama Penerima Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_penerima_kuasa', '... (NIK Penerima Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Hubungan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan', '... (Hubungan dengan Pemberi Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_penerima_kuasa', '... (Alamat Penerima Kuasa)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>PENERIMA KUASA</b>.
    </p>
    <p style="text-align: justify; ">
      <b>KHUSUS</b> untuk mengambil hasil pemeriksaan ${fillVar(vars, 'jenis_pemeriksaan', '... (Jenis Pemeriksaan)')} atas nama Pemberi Kuasa dengan nomor registrasi ${fillVar(vars, 'nomor_registrasi', '... (Nomor Registrasi/Rekam Medis)')}, yang dilakukan pada tanggal ${fillVar(vars, 'tanggal_pemeriksaan', '... (Tanggal Pemeriksaan)')} di ${fillVar(vars, 'nama_fasilitas_kesehatan', '... (Nama Fasilitas Kesehatan)')}.
    </p>
    <p style="text-align: justify; ">
      Kuasa ini saya berikan karena saya tidak dapat mengambil hasil pemeriksaan tersebut secara langsung, dikarenakan ${fillVar(vars, 'alasan', '... (Alasan Tidak Dapat Mengambil Sendiri)')}. Segala hasil pemeriksaan yang diserahkan kepada Penerima Kuasa menjadi tanggung jawab Pemberi Kuasa sepenuhnya.
    </p>
    <p style="text-align: justify; ">
      Demikian surat kuasa ini saya buat dengan sebenar-benarnya untuk dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Penerima Kuasa,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Pemberi Kuasa,</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            ${img == null ? '<br><br><br><br><br>' : ''}
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? '<br><br><br><br><br>'}
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${fillVar(vars, 'nama_penerima_kuasa', '... (Nama Penerima Kuasa)')}</span>
            </p>
          </td>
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
