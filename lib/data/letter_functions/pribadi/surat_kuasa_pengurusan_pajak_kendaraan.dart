import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKuasaPengurusanPajakKendaraanVariables = [
  LetterVariable(key: 'nik_pemberi_kuasa', label: 'NIK Pemberi Kuasa'),
  LetterVariable(key: 'nama_penerima_kuasa', label: 'Nama Penerima Kuasa'),
  LetterVariable(key: 'nik_penerima_kuasa', label: 'NIK Penerima Kuasa'),
  LetterVariable(
      key: 'alamat_penerima_kuasa',
      label: 'Alamat Penerima Kuasa',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'jenis_pengurusan',
      label: 'Jenis Pengurusan',
      type: LetterVariableType.choice,
      options: [
        'pembayaran pajak tahunan dan pengesahan STNK',
        'pembayaran pajak dan penggantian STNK 5 tahunan',
        'balik nama kendaraan bermotor',
        'mutasi kendaraan bermotor',
      ]),
  LetterVariable(key: 'nomor_polisi', label: 'Nomor Polisi'),
  LetterVariable(
      key: 'merek_tipe', label: 'Merek/Tipe', hint: 'mis. Honda Vario 125'),
  LetterVariable(key: 'tahun_pembuatan', label: 'Tahun Pembuatan'),
  LetterVariable(key: 'warna', label: 'Warna'),
  LetterVariable(key: 'nomor_rangka', label: 'Nomor Rangka'),
  LetterVariable(key: 'nomor_mesin', label: 'Nomor Mesin'),
  LetterVariable(key: 'nama_pemilik_stnk', label: 'Atas Nama (STNK/BPKB)'),
  LetterVariable(
      key: 'kantor_samsat',
      label: 'Kantor Samsat',
      hint: 'mis. Samsat Kota Depok'),
];

String suratKuasaPengurusanPajakKendaraan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT KUASA PENGURUSAN KENDARAAN BERMOTOR</b>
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
      Untuk dan atas nama Pemberi Kuasa mengurus ${fillVar(vars, 'jenis_pengurusan', '... (Jenis Pengurusan)')} di ${fillVar(vars, 'kantor_samsat', '... (Kantor Samsat)')} atas kendaraan dengan data sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nomor Polisi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_polisi', '... (Nomor Polisi)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Merek/Tipe</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'merek_tipe', '... (Merek/Tipe)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tahun Pembuatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tahun_pembuatan', '... (Tahun Pembuatan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Warna</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'warna', '... (Warna)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Rangka</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_rangka', '... (Nomor Rangka)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Mesin</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_mesin', '... (Nomor Mesin)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Atas Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_pemilik_stnk', '... (Atas Nama STNK/BPKB)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Penerima Kuasa berhak untuk menyerahkan dan menerima berkas, melakukan pembayaran, menandatangani formulir, serta melakukan segala tindakan yang diperlukan sehubungan dengan pengurusan tersebut, sesuai dengan ketentuan yang berlaku di Kantor Samsat.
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
