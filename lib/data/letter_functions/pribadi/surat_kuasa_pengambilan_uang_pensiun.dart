import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKuasaPengambilanUangPensiunVariables = [
  LetterVariable(key: 'nik', label: 'NIK Pemberi Kuasa'),
  LetterVariable(
      key: 'nomor_pensiun',
      label: 'Nomor Pensiun (Notas/Karip)',
      hint: 'mis. Nomor Pensiun pada SK atau kartu pensiun'),
  LetterVariable(
      key: 'nomor_rekening', label: 'Nomor Rekening Penerimaan Pensiun'),
  LetterVariable(key: 'nama_penerima_kuasa', label: 'Nama Penerima Kuasa'),
  LetterVariable(key: 'nik_penerima_kuasa', label: 'NIK Penerima Kuasa'),
  LetterVariable(
      key: 'hubungan_keluarga',
      label: 'Hubungan dengan Pemberi Kuasa',
      hint: 'mis. Anak Kandung'),
  LetterVariable(
      key: 'alamat_penerima_kuasa',
      label: 'Alamat Penerima Kuasa',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'nama_kantor_bayar',
      label: 'Nama Kantor Bayar',
      hint: 'mis. PT Taspen KC Bandung / Bank BRI Unit Sukajadi'),
  LetterVariable(
      key: 'periode_pembayaran',
      label: 'Periode Pembayaran Pensiun',
      hint: 'mis. bulan Januari s.d. Juni 2026'),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Tidak Dapat Mengambil Sendiri',
      type: LetterVariableType.multiline,
      hint: 'mis. sedang sakit dan menjalani perawatan di rumah'),
];

String suratKuasaPengambilanUangPensiun(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT KUASA PENGAMBILAN UANG PENSIUN</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Yang bertanda tangan di bawah ini, selaku <b>Pemberi Kuasa</b>:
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
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK Pemberi Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Pensiun</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_pensiun', '... (Nomor Pensiun)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Rekening</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_rekening', '... (Nomor Rekening Penerimaan Pensiun)')}</td>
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
      Dengan ini memberikan kuasa kepada, selaku <b>Penerima Kuasa</b>:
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
            <td style="width: 100%">${fillVar(vars, 'hubungan_keluarga', '... (Hubungan dengan Pemberi Kuasa)')}</td>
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
      <b>--------------------------------------- KHUSUS ---------------------------------------</b>
    </p>
    <p style="text-align: justify; ">
      Untuk dan atas nama Pemberi Kuasa mengambil uang pensiun untuk ${fillVar(vars, 'periode_pembayaran', '... (Periode Pembayaran Pensiun)')} di ${fillVar(vars, 'nama_kantor_bayar', '... (Nama Kantor Bayar)')}, termasuk menandatangani tanda terima dan dokumen lain yang diperlukan untuk keperluan tersebut.
    </p>
    <p style="text-align: justify; ">
      Kuasa ini diberikan karena Pemberi Kuasa tidak dapat mengambil sendiri uang pensiun tersebut, dengan alasan ${fillVar(vars, 'alasan', '... (Alasan Tidak Dapat Mengambil Sendiri)')}.
    </p>
    <p style="text-align: justify; ">
      Penerima Kuasa wajib menyerahkan seluruh uang pensiun yang diterima kepada Pemberi Kuasa. Segala akibat yang timbul dari penyalahgunaan surat kuasa ini menjadi tanggung jawab Penerima Kuasa.
    </p>
    <p style="text-align: justify; ">
      Demikian surat kuasa ini dibuat dengan sebenar-benarnya untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <p style="text-align: center;">
      ${account?.letterCityWritten ?? ''}, $dateNow2
    </p>
    <table border="0" style="width:100%">
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Penerima Kuasa,</span>
            <br><br><br><br><br>
            <p>
              <span style="white-space: nowrap">( ${fillVar(vars, 'nama_penerima_kuasa', '... (Nama Penerima Kuasa)')} )</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Pemberi Kuasa,</span>
            <br>
            ${img ?? '<br><br><br><br><br>'}
            <p>
              <span style="white-space: nowrap">( ${account?.name ?? ''} )</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
