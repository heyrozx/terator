import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPerbaikanFasilitasUmumVariables = [
  LetterVariable(
      key: 'nama_penerima',
      label: 'Nama Penerima',
      hint: 'mis. Kepala Desa Sukamaju'),
  LetterVariable(
      key: 'jenis_fasilitas',
      label: 'Jenis Fasilitas',
      hint: 'mis. jalan lingkungan / saluran air / lampu jalan'),
  LetterVariable(
      key: 'lokasi_fasilitas',
      label: 'Lokasi Fasilitas',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'uraian_kerusakan',
      label: 'Uraian Kerusakan',
      type: LetterVariableType.multiline,
      hint: 'mis. jalan berlubang sepanjang 50 meter'),
  LetterVariable(
      key: 'dampak_kerusakan',
      label: 'Dampak Kerusakan',
      type: LetterVariableType.multiline,
      hint: 'mis. sering terjadi kecelakaan pengendara motor'),
  LetterVariable(
      key: 'sejak_kapan',
      label: 'Kerusakan Terjadi Sejak',
      hint: 'mis. Maret 2026'),
];

String suratPermohonanPerbaikanFasilitasUmum(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_penerima', '... (Nama Penerima)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Perbaikan Fasilitas Umum</b></p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Saya yang bertanda tangan di bawah ini, mewakili warga sekitar:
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
      Dengan ini menyampaikan bahwa ${fillVar(vars, 'jenis_fasilitas', '... (Jenis Fasilitas)')} yang berada di ${fillVar(vars, 'lokasi_fasilitas', '... (Lokasi Fasilitas)')} saat ini dalam kondisi rusak sejak ${fillVar(vars, 'sejak_kapan', '... (Kerusakan Terjadi Sejak)')}, dengan uraian kerusakan sebagai berikut: ${fillVar(vars, 'uraian_kerusakan', '... (Uraian Kerusakan)')}.
    </p>
    <p style="text-align: justify; ">
      Kerusakan tersebut sangat mengganggu aktivitas warga, antara lain: ${fillVar(vars, 'dampak_kerusakan', '... (Dampak Kerusakan)')}. Warga telah berupaya melakukan perbaikan sementara secara swadaya, namun kerusakan memerlukan penanganan yang lebih menyeluruh.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, kami memohon kepada Bapak/Ibu agar berkenan menindaklanjuti dan melakukan perbaikan atas fasilitas tersebut demi keamanan dan kenyamanan bersama. Sebagai bahan pertimbangan, kami bersedia melampirkan dokumentasi foto kondisi fasilitas dan daftar tanda tangan warga.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini kami sampaikan. Atas perhatian dan bantuan Bapak/Ibu, kami ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Hormat kami,</span>
            <br>
            <span style="white-space: nowrap">Perwakilan Warga</span>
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
