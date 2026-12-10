import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanPenanggungBiayaPerjalananVariables = [
  LetterVariable(key: 'nik', label: 'NIK Penanggung'),
  LetterVariable(key: 'pekerjaan', label: 'Pekerjaan Penanggung'),
  LetterVariable(key: 'nama_pelaku_perjalanan', label: 'Nama yang Ditanggung'),
  LetterVariable(key: 'nomor_paspor', label: 'Nomor Paspor yang Ditanggung'),
  LetterVariable(
      key: 'hubungan',
      label: 'Hubungan dengan Penanggung',
      hint: 'mis. Anak Kandung/Istri'),
  LetterVariable(
      key: 'negara_tujuan', label: 'Negara/Kota Tujuan', hint: 'mis. Jepang'),
  LetterVariable(
      key: 'tujuan_perjalanan',
      label: 'Tujuan Perjalanan',
      hint: 'mis. wisata/kunjungan keluarga'),
  LetterVariable(
      key: 'tanggal_berangkat',
      label: 'Tanggal Berangkat',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_kembali',
      label: 'Tanggal Kembali',
      type: LetterVariableType.date),
];

String suratPernyataanPenanggungBiayaPerjalanan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN PENANGGUNG BIAYA PERJALANAN</b>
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
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK Penanggung)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan', '... (Pekerjaan Penanggung)')}</td>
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
          <tr>
            <td style="white-space: nowrap">Email</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.email ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini menyatakan bahwa saya bersedia menanggung seluruh biaya perjalanan, meliputi biaya transportasi, akomodasi, konsumsi, asuransi, dan kebutuhan lain selama perjalanan, atas nama:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_pelaku_perjalanan', '... (Nama yang Ditanggung)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Paspor</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_paspor', '... (Nomor Paspor)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Hubungan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan', '... (Hubungan dengan Penanggung)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      yang akan melakukan perjalanan ke ${fillVar(vars, 'negara_tujuan', '... (Negara/Kota Tujuan)')} untuk keperluan ${fillVar(vars, 'tujuan_perjalanan', '... (Tujuan Perjalanan)')} pada tanggal ${fillVar(vars, 'tanggal_berangkat', '... (Tanggal Berangkat)')} sampai dengan tanggal ${fillVar(vars, 'tanggal_kembali', '... (Tanggal Kembali)')}.
    </p>
    <p style="text-align: justify; ">
      Saya juga menjamin bahwa yang bersangkutan akan mematuhi peraturan yang berlaku di negara tujuan dan kembali ke Indonesia sesuai jadwal yang telah ditentukan. Sebagai bukti kemampuan finansial, bersama surat ini saya lampirkan rekening koran/bukti penghasilan saya.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini saya buat dengan sebenar-benarnya untuk dapat dipergunakan sebagaimana mestinya.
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
