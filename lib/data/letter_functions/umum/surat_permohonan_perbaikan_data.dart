import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPerbaikanDataVariables = [
  LetterVariable(
      key: 'nama_tujuan',
      label: 'Instansi yang Dituju',
      hint: 'mis. Kepala Kantor BPJS Kesehatan Cabang Bekasi'),
  LetterVariable(
      key: 'nomor_terdaftar',
      label: 'Nomor Terdaftar',
      hint: 'mis. nomor rekening, nomor peserta, NIK'),
  LetterVariable(
      key: 'data_diperbaiki',
      label: 'Data yang Diperbaiki',
      hint: 'mis. Nama, Tanggal Lahir'),
  LetterVariable(key: 'data_tertulis', label: 'Data Tertulis Saat Ini'),
  LetterVariable(key: 'data_benar', label: 'Data yang Benar'),
  LetterVariable(
      key: 'dokumen_pendukung',
      label: 'Dokumen Pendukung',
      type: LetterVariableType.multiline,
      hint: 'mis. fotokopi akta kelahiran dan kartu keluarga'),
];

String suratPermohonanPerbaikanData(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Permohonan Perbaikan Data</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_tujuan', '... (Instansi yang Dituju)')}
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
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Terdaftar</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_terdaftar', '... (Nomor Terdaftar)')}</td>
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
      Dengan ini mengajukan permohonan perbaikan data karena terdapat kesalahan pencatatan pada data saya, dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Data yang Diperbaiki</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'data_diperbaiki', '... (Data yang Diperbaiki)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tertulis</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'data_tertulis', '... (Data Tertulis Saat Ini)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Seharusnya</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'data_benar', '... (Data yang Benar)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama surat ini saya lampirkan:
    </p>
    <ul>
      <li>Fotokopi KTP</li>
      <li>${fillVar(vars, 'dokumen_pendukung', '... (Dokumen Pendukung)')}</li>
    </ul>
    <p style="text-align: justify; ">
      Saya menyatakan bahwa data yang saya sampaikan adalah benar dan dapat dipertanggungjawabkan.
    </p>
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
