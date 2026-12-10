import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPengantarPindahDatangVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'rt_rw', label: 'RT/RW', hint: 'mis. RT 05 / RW 01'),
  LetterVariable(key: 'desa_kelurahan', label: 'Desa/Kelurahan'),
  LetterVariable(key: 'kecamatan', label: 'Kecamatan'),
  LetterVariable(key: 'nik', label: 'NIK'),
  LetterVariable(key: 'nomor_kk', label: 'Nomor Kartu Keluarga'),
  LetterVariable(
      key: 'alamat_asal',
      label: 'Alamat Asal',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'alamat_baru',
      label: 'Alamat Baru',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'tanggal_datang',
      label: 'Tanggal Kedatangan',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'jumlah_pengikut',
      label: 'Jumlah Anggota Keluarga yang Ikut',
      type: LetterVariableType.number),
  LetterVariable(key: 'nama_ketua_rt', label: 'Nama Ketua RT'),
];

String suratPengantarPindahDatang(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PENGANTAR PINDAH DATANG</b>
      <br>
      Nomor: ${fillVar(vars, 'nomor_surat', '... (Nomor Surat)')}
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Yang bertanda tangan di bawah ini, Ketua ${fillVar(vars, 'rt_rw', '... (RT/RW)')} Desa/Kelurahan ${fillVar(vars, 'desa_kelurahan', '... (Desa/Kelurahan)')}, Kecamatan ${fillVar(vars, 'kecamatan', '... (Kecamatan)')}, dengan ini menerangkan bahwa:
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
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor KK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_kk', '... (Nomor Kartu Keluarga)')}</td>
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
            <td style="white-space: nowrap">Agama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.religion ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Status Perkawinan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.maritalStatus ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat Asal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_asal', '... (Alamat Asal)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat Baru</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_baru', '... (Alamat Baru)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tanggal Kedatangan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_datang', '... (Tanggal Kedatangan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pengikut</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_pengikut', '... (Jumlah Anggota Keluarga yang Ikut)', suffix: ' orang')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adalah benar telah datang dan melaporkan diri sebagai penduduk baru di wilayah kami. Surat pengantar ini diberikan sebagai kelengkapan pengurusan administrasi kependudukan pindah datang di kantor Desa/Kelurahan ${fillVar(vars, 'desa_kelurahan', '... (Desa/Kelurahan)')}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pengantar ini dibuat untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <br>
            <span style="white-space: nowrap">Pemohon,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Ketua ${fillVar(vars, 'rt_rw', '... (RT/RW)')},</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? '<br><br><br><br><br>'}
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            ${img == null ? '<br><br><br><br><br>' : ''}
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${account?.name ?? ''}</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${fillVar(vars, 'nama_ketua_rt', '... (Nama Ketua RT)')}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
