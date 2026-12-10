import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKeteranganAnakYatimPiatuVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'rt_rw', label: 'RT/RW', hint: 'mis. RT 05 / RW 01'),
  LetterVariable(key: 'desa_kelurahan', label: 'Desa/Kelurahan'),
  LetterVariable(key: 'kecamatan', label: 'Kecamatan'),
  LetterVariable(key: 'nik', label: 'NIK'),
  LetterVariable(
      key: 'status_anak',
      label: 'Status Anak',
      type: LetterVariableType.choice,
      options: ['Yatim', 'Piatu', 'Yatim Piatu']),
  LetterVariable(key: 'nama_ayah', label: 'Nama Ayah'),
  LetterVariable(
      key: 'keterangan_ayah',
      label: 'Keterangan Ayah',
      hint: 'mis. Meninggal dunia tahun 2019 / Masih hidup'),
  LetterVariable(key: 'nama_ibu', label: 'Nama Ibu'),
  LetterVariable(
      key: 'keterangan_ibu',
      label: 'Keterangan Ibu',
      hint: 'mis. Meninggal dunia tahun 2021 / Masih hidup'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      hint: 'mis. Pengajuan beasiswa / Bantuan pendidikan'),
  LetterVariable(key: 'nama_ketua_rt', label: 'Nama Ketua RT'),
];

String suratKeteranganAnakYatimPiatu(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT KETERANGAN ANAK YATIM/PIATU</b>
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
            <td style="white-space: nowrap">Sekolah/Kampus</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.educationInstitution ?? ''}</td>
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
      Adalah benar warga kami yang berstatus sebagai anak ${fillVar(vars, 'status_anak', '... (Status Anak)')}, dengan keterangan orang tua sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama Ayah</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_ayah', '... (Nama Ayah)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Keterangan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'keterangan_ayah', '... (Keterangan Ayah)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nama Ibu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_ibu', '... (Nama Ibu)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Keterangan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'keterangan_ibu', '... (Keterangan Ibu)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Surat keterangan ini diberikan kepada yang bersangkutan untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan)')}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat keterangan ini dibuat dengan sebenarnya untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <br>
            <span style="white-space: nowrap">Yang bersangkutan,</span>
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
