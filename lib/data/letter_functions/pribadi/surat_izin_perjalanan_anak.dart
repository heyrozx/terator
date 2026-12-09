import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratIzinPerjalananAnakVariables = [
  LetterVariable(key: 'nik', label: 'NIK Orang Tua/Wali'),
  LetterVariable(
      key: 'hubungan',
      label: 'Hubungan dengan Anak',
      type: LetterVariableType.choice,
      options: ['Ayah Kandung', 'Ibu Kandung', 'Wali']),
  LetterVariable(key: 'nama_anak', label: 'Nama Anak'),
  LetterVariable(key: 'tempat_tgl_lahir_anak', label: 'Tempat/Tgl. Lahir Anak'),
  LetterVariable(
      key: 'nomor_identitas_anak',
      label: 'No. Identitas Anak',
      hint: 'mis. NIK / Nomor Paspor'),
  LetterVariable(key: 'nama_pendamping', label: 'Nama Pendamping'),
  LetterVariable(
      key: 'hubungan_pendamping',
      label: 'Hubungan Pendamping dengan Anak',
      hint: 'mis. Paman / Guru Pembimbing'),
  LetterVariable(
      key: 'nomor_telepon_pendamping', label: 'No. Telepon Pendamping'),
  LetterVariable(key: 'tujuan', label: 'Tujuan Perjalanan'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      hint: 'mis. liburan / mengikuti lomba'),
  LetterVariable(
      key: 'tanggal_berangkat',
      label: 'Tanggal Berangkat',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_kembali',
      label: 'Tanggal Kembali',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'moda_transportasi',
      label: 'Moda Transportasi',
      hint: 'mis. Pesawat Garuda Indonesia GA-123'),
];

String suratIzinPerjalananAnak(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT IZIN PERJALANAN ANAK DI BAWAH UMUR</b>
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
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK Orang Tua/Wali)')}</td>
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
      Selaku ${fillVar(vars, 'hubungan', '... (Hubungan dengan Anak)')} dari:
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
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tempat_tgl_lahir_anak', '... (Tempat/Tgl. Lahir Anak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Identitas</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_identitas_anak', '... (No. Identitas Anak)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini memberikan izin kepada anak saya tersebut untuk melakukan perjalanan dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Tujuan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tujuan', '... (Tujuan Perjalanan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Keperluan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'keperluan', '... (Keperluan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tanggal Berangkat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_berangkat', '... (Tanggal Berangkat)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tanggal Kembali</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_kembali', '... (Tanggal Kembali)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Transportasi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'moda_transportasi', '... (Moda Transportasi)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selama perjalanan, anak saya akan didampingi oleh ${fillVar(vars, 'nama_pendamping', '... (Nama Pendamping)')} selaku ${fillVar(vars, 'hubungan_pendamping', '... (Hubungan Pendamping dengan Anak)')}, yang dapat dihubungi melalui nomor ${fillVar(vars, 'nomor_telepon_pendamping', '... (No. Telepon Pendamping)')}.
    </p>
    <p style="text-align: justify; ">
      Segala hal yang berkaitan dengan perjalanan tersebut menjadi tanggung jawab saya sepenuhnya selaku orang tua/wali. Bersama surat ini saya lampirkan fotokopi KTP saya dan dokumen identitas anak.
    </p>
    <p style="text-align: justify; ">
      Demikian surat izin ini saya buat dengan sebenar-benarnya untuk dapat dipergunakan sebagaimana mestinya.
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
