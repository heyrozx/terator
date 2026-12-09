import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKuasaPengurusanSertifikatTanahVariables = [
  LetterVariable(key: 'nik_pemberi_kuasa', label: 'NIK Pemberi Kuasa'),
  LetterVariable(
      key: 'pekerjaan_pemberi_kuasa', label: 'Pekerjaan Pemberi Kuasa'),
  LetterVariable(key: 'nama_penerima_kuasa', label: 'Nama Penerima Kuasa'),
  LetterVariable(key: 'nik_penerima_kuasa', label: 'NIK Penerima Kuasa'),
  LetterVariable(
      key: 'pekerjaan_penerima_kuasa', label: 'Pekerjaan Penerima Kuasa'),
  LetterVariable(
      key: 'alamat_penerima_kuasa',
      label: 'Alamat Penerima Kuasa',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'jenis_pengurusan',
      label: 'Jenis Pengurusan',
      type: LetterVariableType.choice,
      options: [
        'pendaftaran tanah pertama kali (penerbitan sertifikat)',
        'balik nama sertifikat',
        'pemecahan sertifikat',
        'penggantian sertifikat hilang/rusak',
        'pengecekan sertifikat',
      ]),
  LetterVariable(
      key: 'jenis_hak', label: 'Jenis Hak', hint: 'mis. Hak Milik No. 1234'),
  LetterVariable(
      key: 'luas_tanah',
      label: 'Luas Tanah (m²)',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'letak_tanah',
      label: 'Letak Tanah',
      type: LetterVariableType.multiline,
      hint: 'desa/kelurahan, kecamatan, kabupaten/kota'),
  LetterVariable(
      key: 'kantor_pertanahan',
      label: 'Kantor Pertanahan',
      hint: 'mis. Kantor Pertanahan Kabupaten Sleman'),
];

String suratKuasaPengurusanSertifikatTanah(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT KUASA PENGURUSAN SERTIFIKAT TANAH</b>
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
            <td style="width: 100%">${fillVar(vars, 'nik_pemberi_kuasa', '... (NIK Pemberi Kuasa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan_pemberi_kuasa', '... (Pekerjaan Pemberi Kuasa)')}</td>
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
      Selanjutnya disebut sebagai <b>Pemberi Kuasa</b>, dengan ini memberikan kuasa kepada:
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
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan_penerima_kuasa', '... (Pekerjaan Penerima Kuasa)')}</td>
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
      Selanjutnya disebut sebagai <b>Penerima Kuasa</b>.
    </p>
    <p style="text-align: center;">
      <b>KHUSUS</b>
    </p>
    <p style="text-align: justify; ">
      Untuk dan atas nama Pemberi Kuasa mengurus ${fillVar(vars, 'jenis_pengurusan', '... (Jenis Pengurusan)')} di ${fillVar(vars, 'kantor_pertanahan', '... (Kantor Pertanahan)')} atas sebidang tanah dengan keterangan sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Jenis Hak</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jenis_hak', '... (Jenis Hak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Luas Tanah</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'luas_tanah', '... (Luas Tanah)', suffix: ' m²')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap; vertical-align:top;">Letak Tanah</td>
            <td style="vertical-align:top;">:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'letak_tanah', '... (Letak Tanah)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Untuk keperluan tersebut, Penerima Kuasa berhak menghadap pejabat yang berwenang, mengajukan permohonan, melengkapi dan menandatangani berkas, membayar biaya yang diperlukan, menerima sertifikat beserta tanda terimanya, serta melakukan segala tindakan lain yang diperlukan sepanjang tidak bertentangan dengan peraturan perundang-undangan.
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
