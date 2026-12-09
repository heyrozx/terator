import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanBersediaIsolasiMandiriVariables = [
  LetterVariable(
      key: 'tanggal_pemeriksaan',
      label: 'Tanggal Pemeriksaan',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'fasilitas_kesehatan',
      label: 'Fasilitas Kesehatan',
      hint: 'mis. Puskesmas Cibeunying'),
  LetterVariable(
      key: 'status_kesehatan',
      label: 'Hasil Pemeriksaan',
      hint: 'mis. suspek penyakit menular / kontak erat pasien TBC'),
  LetterVariable(
      key: 'alamat_isolasi',
      label: 'Alamat Isolasi',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'jumlah_hari',
      label: 'Jumlah Hari',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'tanggal_mulai',
      label: 'Tanggal Mulai',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_selesai',
      label: 'Tanggal Selesai',
      type: LetterVariableType.date),
];

String suratPernyataanBersediaIsolasiMandiri(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN BERSEDIA ISOLASI MANDIRI</b>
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
      Berdasarkan hasil pemeriksaan pada tanggal ${fillVar(vars, 'tanggal_pemeriksaan', '... (Tanggal Pemeriksaan)')} di ${fillVar(vars, 'fasilitas_kesehatan', '... (Fasilitas Kesehatan)')}, saya dinyatakan ${fillVar(vars, 'status_kesehatan', '... (Hasil Pemeriksaan)')}. Dengan ini saya menyatakan bersedia melakukan isolasi mandiri di ${fillVar(vars, 'alamat_isolasi', '... (Alamat Isolasi)')} selama ${fillVar(vars, 'jumlah_hari', '... (Jumlah Hari)')} hari, terhitung mulai tanggal ${fillVar(vars, 'tanggal_mulai', '... (Tanggal Mulai)')} sampai dengan ${fillVar(vars, 'tanggal_selesai', '... (Tanggal Selesai)')}.
    </p>
    <p style="text-align: justify; ">
      Selama menjalani isolasi mandiri, saya bersedia untuk:
    </p>
    <ul>
      <li style="text-align: justify; ">Tidak keluar rumah dan tidak menerima tamu, kecuali untuk keperluan pemeriksaan atau pengobatan.</li>
      <li style="text-align: justify; ">Menggunakan masker, menjaga jarak dengan anggota keluarga, serta menggunakan peralatan makan dan mandi tersendiri.</li>
      <li style="text-align: justify; ">Mengonsumsi obat sesuai anjuran petugas kesehatan dan melaporkan kondisi kesehatan saya secara berkala.</li>
      <li style="text-align: justify; ">Segera menghubungi fasilitas kesehatan terdekat apabila kondisi saya memburuk.</li>
    </ul>
    <p style="text-align: justify; ">
      Apabila saya melanggar ketentuan di atas, saya bersedia menerima sanksi sesuai dengan peraturan yang berlaku.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini saya buat dengan sebenar-benarnya, dalam keadaan sadar dan tanpa paksaan dari pihak manapun.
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
