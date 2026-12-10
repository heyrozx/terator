import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKeteranganTerdampakBencanaVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'rt_rw', label: 'RT/RW', hint: 'mis. RT 05 / RW 01'),
  LetterVariable(key: 'desa_kelurahan', label: 'Desa/Kelurahan'),
  LetterVariable(key: 'kecamatan', label: 'Kecamatan'),
  LetterVariable(key: 'nik', label: 'NIK'),
  LetterVariable(
      key: 'jumlah_anggota_keluarga',
      label: 'Jumlah Anggota Keluarga',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'jenis_bencana',
      label: 'Jenis Bencana',
      hint: 'mis. Banjir / Tanah longsor / Kebakaran / Angin puting beliung'),
  LetterVariable(
      key: 'tanggal_kejadian',
      label: 'Tanggal Kejadian',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'kerugian',
      label: 'Kerusakan/Kerugian yang Dialami',
      type: LetterVariableType.multiline,
      hint: 'mis. Atap rumah rusak berat, perabot rumah tangga terendam'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      hint: 'mis. Pengajuan bantuan korban bencana'),
  LetterVariable(key: 'nama_ketua_rt', label: 'Nama Ketua RT'),
];

String suratKeteranganTerdampakBencana(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT KETERANGAN TERDAMPAK BENCANA</b>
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
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jumlah Anggota Keluarga</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_anggota_keluarga', '... (Jumlah Anggota Keluarga)', suffix: ' orang')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adalah benar warga kami yang terdampak bencana ${fillVar(vars, 'jenis_bencana', '... (Jenis Bencana)')} yang terjadi pada ${fillVar(vars, 'tanggal_kejadian', '... (Tanggal Kejadian)')}. Akibat kejadian tersebut, yang bersangkutan mengalami kerusakan/kerugian berupa:
    </p>
    <p style="text-align: justify; ">
      ${fillVar(vars, 'kerugian', '... (Kerusakan/Kerugian yang Dialami)')}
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
