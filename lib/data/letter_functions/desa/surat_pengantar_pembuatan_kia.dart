import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPengantarPembuatanKiaVariables = [
  LetterVariable(key: 'nomor_surat', label: 'Nomor Surat'),
  LetterVariable(key: 'rt_rw', label: 'RT/RW', hint: 'mis. RT 05 / RW 01'),
  LetterVariable(key: 'desa_kelurahan', label: 'Desa/Kelurahan'),
  LetterVariable(key: 'kecamatan', label: 'Kecamatan'),
  LetterVariable(key: 'nik_pemohon', label: 'NIK Orang Tua'),
  LetterVariable(key: 'nomor_kk', label: 'Nomor Kartu Keluarga'),
  LetterVariable(key: 'nama_anak', label: 'Nama Anak'),
  LetterVariable(key: 'nik_anak', label: 'NIK Anak'),
  LetterVariable(
      key: 'ttl_anak',
      label: 'Tempat/Tgl. Lahir Anak',
      hint: 'mis. Bandung, 3 Maret 2020'),
  LetterVariable(
      key: 'jenis_kelamin_anak',
      label: 'Jenis Kelamin Anak',
      type: LetterVariableType.choice,
      options: ['Laki-laki', 'Perempuan']),
  LetterVariable(key: 'nomor_akta', label: 'Nomor Akta Kelahiran Anak'),
  LetterVariable(key: 'nama_ketua_rt', label: 'Nama Ketua RT'),
];

String suratPengantarPembuatanKia(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PENGANTAR PEMBUATAN KARTU IDENTITAS ANAK (KIA)</b>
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
            <td style="white-space: nowrap">Nama Orang Tua</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.name ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_pemohon', '... (NIK Orang Tua)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor KK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_kk', '... (Nomor Kartu Keluarga)')}</td>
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
      Adalah benar warga kami yang bermaksud mengurus pembuatan Kartu Identitas Anak (KIA) untuk anaknya dengan data sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama Anak</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_anak', '... (Nama Anak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK Anak</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_anak', '... (NIK Anak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat / Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'ttl_anak', '... (Tempat/Tgl. Lahir Anak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jenis Kelamin</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jenis_kelamin_anak', '... (Jenis Kelamin Anak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Akta Kelahiran</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_akta', '... (Nomor Akta Kelahiran Anak)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, mohon kiranya yang bersangkutan dapat diberikan pelayanan pembuatan KIA sesuai dengan ketentuan yang berlaku.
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
