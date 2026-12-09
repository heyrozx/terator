import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPersetujuanImunisasiAnakVariables = [
  LetterVariable(key: 'nama_anak', label: 'Nama Anak'),
  LetterVariable(key: 'ttl_anak', label: 'Tempat / Tgl. Lahir Anak'),
  LetterVariable(
      key: 'kelas_sekolah_anak',
      label: 'Kelas/Sekolah Anak',
      hint: 'mis. Kelas 1 SDN 3 Sukamaju'),
  LetterVariable(
      key: 'persetujuan',
      label: 'Persetujuan',
      type: LetterVariableType.choice,
      options: ['SETUJU', 'TIDAK SETUJU']),
  LetterVariable(
      key: 'jenis_imunisasi',
      label: 'Jenis Imunisasi',
      hint: 'mis. Campak-Rubella (MR) / DT / Td / HPV'),
  LetterVariable(
      key: 'nama_kegiatan',
      label: 'Nama Kegiatan',
      hint: 'mis. Bulan Imunisasi Anak Sekolah (BIAS)'),
  LetterVariable(
      key: 'tanggal_imunisasi',
      label: 'Tanggal Imunisasi',
      type: LetterVariableType.dateWithDay),
  LetterVariable(key: 'tempat_imunisasi', label: 'Tempat Imunisasi'),
  LetterVariable(
      key: 'catatan_kesehatan_anak',
      label: 'Catatan Kesehatan Anak',
      type: LetterVariableType.multiline,
      hint: 'mis. Alergi telur / Tidak ada'),
];

String suratPersetujuanImunisasiAnak(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERSETUJUAN IMUNISASI ANAK</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Saya yang bertanda tangan di bawah ini:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama Orang Tua/Wali</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.name ?? ''}</td>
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
      Selaku orang tua/wali dari:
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
            <td style="white-space: nowrap">Tempat / Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'ttl_anak', '... (Tempat / Tgl. Lahir Anak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Kelas/Sekolah</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'kelas_sekolah_anak', '... (Kelas/Sekolah Anak)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini menyatakan ${fillVar(vars, 'persetujuan', '... (Persetujuan)')} anak saya tersebut di atas diberikan imunisasi ${fillVar(vars, 'jenis_imunisasi', '... (Jenis Imunisasi)')} dalam kegiatan ${fillVar(vars, 'nama_kegiatan', '... (Nama Kegiatan)')} yang dilaksanakan pada ${fillVar(vars, 'tanggal_imunisasi', '... (Tanggal Imunisasi)')} di ${fillVar(vars, 'tempat_imunisasi', '... (Tempat Imunisasi)')}.
    </p>
    <p style="text-align: justify; ">
      Saya telah memperoleh penjelasan mengenai manfaat imunisasi tersebut serta kemungkinan reaksi ringan yang dapat timbul setelah imunisasi, seperti demam, nyeri, atau bengkak di bekas suntikan. Adapun catatan kesehatan anak yang perlu diketahui oleh petugas adalah: ${fillVar(vars, 'catatan_kesehatan_anak', '... (Catatan Kesehatan Anak)')}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat persetujuan ini saya buat dengan sebenar-benarnya untuk dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Orang Tua/Wali,</span>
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
