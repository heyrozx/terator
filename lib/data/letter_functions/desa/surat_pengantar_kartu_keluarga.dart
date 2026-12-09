import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPengantarKartuKeluargaVariables = [
  LetterVariable(
      key: 'alamat_rt_rw',
      label: 'Wilayah RT/RW',
      hint: 'mis. RT 03 / RW 05 Kelurahan Sukamaju'),
  LetterVariable(key: 'nik', label: 'NIK'),
  LetterVariable(key: 'pekerjaan', label: 'Pekerjaan'),
  LetterVariable(
      key: 'jenis_permohonan',
      label: 'Jenis Permohonan',
      type: LetterVariableType.choice,
      options: [
        'Pembuatan Kartu Keluarga Baru',
        'Penambahan Anggota Keluarga',
        'Pengurangan Anggota Keluarga',
        'Perubahan Data Kartu Keluarga',
        'Penggantian Kartu Keluarga Hilang/Rusak',
      ]),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Permohonan',
      type: LetterVariableType.multiline,
      hint: 'mis. baru menikah dan pisah KK dari orang tua'),
  LetterVariable(key: 'nama_ketua_rt_rw', label: 'Nama Ketua RT/RW'),
];

String suratPengantarKartuKeluarga(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PENGANTAR PEMBUATAN KARTU KELUARGA</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Yang bertanda tangan di bawah ini Ketua RT/RW ${fillVar(vars, 'alamat_rt_rw', '... (Wilayah RT/RW)')}, dengan ini memberikan pengantar kepada:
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
            <td style="white-space: nowrap">Status Perkawinan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.maritalStatus ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan', '... (Pekerjaan)')}</td>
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
      Adalah benar warga kami yang berdomisili di wilayah tersebut di atas. Yang bersangkutan bermaksud mengurus ${fillVar(vars, 'jenis_permohonan', '... (Jenis Permohonan)')} di Kantor Desa/Kelurahan dan Dinas Kependudukan dan Pencatatan Sipil, dengan alasan ${fillVar(vars, 'alasan', '... (Alasan Permohonan)')}.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, kami mohon kepada pihak yang berwenang untuk dapat memberikan pelayanan sebagaimana mestinya kepada yang bersangkutan.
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
            <span style="white-space: nowrap">Ketua RT/RW,</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? '<br><br><br><br><br>'}
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            &nbsp;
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
              <span style="white-space: nowrap">${fillVar(vars, 'nama_ketua_rt_rw', '... (Nama Ketua RT/RW)')}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
