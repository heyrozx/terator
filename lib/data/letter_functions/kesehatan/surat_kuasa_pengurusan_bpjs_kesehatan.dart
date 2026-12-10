import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKuasaPengurusanBpjsKesehatanVariables = [
  LetterVariable(
      key: 'nik', label: 'NIK Pemberi Kuasa', type: LetterVariableType.number),
  LetterVariable(
      key: 'nomor_kartu_bpjs',
      label: 'Nomor Kartu BPJS Kesehatan',
      type: LetterVariableType.number),
  LetterVariable(key: 'nama_penerima_kuasa', label: 'Nama Penerima Kuasa'),
  LetterVariable(
      key: 'nik_penerima_kuasa',
      label: 'NIK Penerima Kuasa',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'alamat_penerima_kuasa',
      label: 'Alamat Penerima Kuasa',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'hubungan_penerima_kuasa',
      label: 'Hubungan dengan Pemberi Kuasa',
      hint: 'mis. Suami/Istri/Anak/Saudara'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan Pengurusan',
      type: LetterVariableType.multiline,
      hint: 'mis. perubahan data peserta / pindah faskes / cetak ulang kartu'),
  LetterVariable(
      key: 'alasan_tidak_hadir',
      label: 'Alasan Tidak Dapat Hadir',
      hint: 'mis. sedang dirawat di rumah sakit'),
];

String suratKuasaPengurusanBpjsKesehatan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT KUASA</b>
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
            <td style="width: 100%">${account?.name ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK Pemberi Kuasa)')}</td>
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
            <td style="white-space: nowrap">No. Kartu BPJS</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_kartu_bpjs', '... (Nomor Kartu BPJS Kesehatan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>Pemberi Kuasa</b>. Dengan ini memberikan kuasa kepada:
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
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_penerima_kuasa', '... (Alamat Penerima Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Hubungan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan_penerima_kuasa', '... (Hubungan dengan Pemberi Kuasa)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>Penerima Kuasa</b>.
    </p>
    <p style="text-align: justify; ">
      <b>KHUSUS</b> untuk mewakili Pemberi Kuasa dalam mengurus administrasi kepesertaan BPJS Kesehatan di kantor BPJS Kesehatan maupun fasilitas kesehatan terkait, yaitu ${fillVar(vars, 'keperluan', '... (Keperluan Pengurusan)')}. Kuasa ini diberikan karena Pemberi Kuasa tidak dapat hadir sendiri dengan alasan ${fillVar(vars, 'alasan_tidak_hadir', '... (Alasan Tidak Dapat Hadir)')}.
    </p>
    <p style="text-align: justify; ">
      Penerima Kuasa berhak mengisi formulir, menyerahkan dan menerima dokumen, serta menandatangani berkas yang diperlukan sepanjang berkaitan dengan keperluan tersebut. Segala akibat yang timbul dari pelaksanaan kuasa ini menjadi tanggung jawab Pemberi Kuasa.
    </p>
    <p style="text-align: justify; ">
      Demikian surat kuasa ini dibuat dengan sebenar-benarnya untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">&nbsp;</span>
            <br>
            <span style="white-space: nowrap">Penerima Kuasa,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Pemberi Kuasa,</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <br><br><br><br><br>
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
