import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPenerbitanAktaKelahiranVariables = [
  LetterVariable(
      key: 'kabupaten_kota',
      label: 'Kabupaten/Kota Dinas Dukcapil',
      hint: 'mis. Kota Bandung'),
  LetterVariable(key: 'nik', label: 'NIK Pemohon'),
  LetterVariable(key: 'nomor_kk', label: 'Nomor Kartu Keluarga'),
  LetterVariable(
      key: 'hubungan',
      label: 'Hubungan dengan Anak',
      type: LetterVariableType.choice,
      options: ['Ayah Kandung', 'Ibu Kandung', 'Wali']),
  LetterVariable(key: 'nama_anak', label: 'Nama Anak'),
  LetterVariable(
      key: 'jenis_kelamin_anak',
      label: 'Jenis Kelamin Anak',
      type: LetterVariableType.choice,
      options: ['Laki-laki', 'Perempuan']),
  LetterVariable(key: 'tempat_lahir_anak', label: 'Tempat Lahir Anak'),
  LetterVariable(
      key: 'tanggal_lahir_anak',
      label: 'Tanggal Lahir Anak',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'anak_ke', label: 'Anak Ke-', type: LetterVariableType.number),
  LetterVariable(key: 'nama_ayah', label: 'Nama Ayah'),
  LetterVariable(key: 'nama_ibu', label: 'Nama Ibu'),
];

String suratPermohonanPenerbitanAktaKelahiran(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal: <b>Permohonan Penerbitan Akta Kelahiran</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Kepala Dinas Kependudukan dan Pencatatan Sipil
      <br>
      ${fillVar(vars, 'kabupaten_kota', '... (Kabupaten/Kota)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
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
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK Pemohon)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Kartu Keluarga</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_kk', '... (Nomor Kartu Keluarga)')}</td>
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
            <td style="white-space: nowrap">Hubungan dengan Anak</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hubungan', '... (Hubungan dengan Anak)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan penerbitan Akta Kelahiran untuk anak dengan data sebagai berikut:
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
            <td style="white-space: nowrap">Jenis Kelamin</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jenis_kelamin_anak', '... (Jenis Kelamin Anak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tempat_lahir_anak', '... (Tempat Lahir Anak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Hari/Tanggal Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_lahir_anak', '... (Tanggal Lahir Anak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Anak Ke-</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'anak_ke', '... (Anak Ke-)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nama Ayah</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_ayah', '... (Nama Ayah)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nama Ibu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_ibu', '... (Nama Ibu)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama surat ini saya lampirkan persyaratan sebagai berikut:
    </p>
    <ul>
      <li>Surat keterangan kelahiran dari rumah sakit/bidan/puskesmas;</li>
      <li>Fotokopi Kartu Keluarga;</li>
      <li>Fotokopi KTP kedua orang tua;</li>
      <li>Fotokopi buku nikah/akta perkawinan orang tua;</li>
      <li>Fotokopi KTP dua orang saksi kelahiran.</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan bantuan Bapak/Ibu, saya ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Hormat saya,</span>
            <br>
            <span style="white-space: nowrap">Pemohon,</span>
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
