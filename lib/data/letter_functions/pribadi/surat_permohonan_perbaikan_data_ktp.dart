import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPerbaikanDataKtpVariables = [
  LetterVariable(
      key: 'kabupaten_kota',
      label: 'Kabupaten/Kota Dinas Dukcapil',
      hint: 'mis. Kota Bandung'),
  LetterVariable(key: 'nik', label: 'NIK'),
  LetterVariable(key: 'nomor_kk', label: 'Nomor Kartu Keluarga'),
  LetterVariable(
      key: 'data_yang_diperbaiki',
      label: 'Data yang Diperbaiki',
      hint: 'mis. Tanggal Lahir/Pekerjaan/Status Perkawinan'),
  LetterVariable(
      key: 'data_tertulis',
      label: 'Data yang Tertulis Saat Ini',
      hint: 'mis. 12 Mei 1995'),
  LetterVariable(
      key: 'data_seharusnya',
      label: 'Data yang Seharusnya',
      hint: 'mis. 21 Mei 1995'),
  LetterVariable(
      key: 'dokumen_pendukung',
      label: 'Dokumen Pendukung',
      type: LetterVariableType.multiline,
      hint: 'mis. Akta Kelahiran dan Ijazah terakhir'),
];

String suratPermohonanPerbaikanDataKtp(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal: <b>Permohonan Perbaikan Data KTP Elektronik</b>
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
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Kartu Keluarga</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_kk', '... (Nomor Kartu Keluarga)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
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
            <td style="white-space: nowrap">No. Telp</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan perbaikan data pada KTP Elektronik saya, karena terdapat kesalahan pada data ${fillVar(vars, 'data_yang_diperbaiki', '... (Data yang Diperbaiki)')} dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Tertulis</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'data_tertulis', '... (Data yang Tertulis Saat Ini)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Seharusnya</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'data_seharusnya', '... (Data yang Seharusnya)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sebagai dasar perbaikan, bersama surat ini saya lampirkan ${fillVar(vars, 'dokumen_pendukung', '... (Dokumen Pendukung)')}, beserta KTP Elektronik asli dan fotokopi Kartu Keluarga.
    </p>
    <p style="text-align: justify; ">
      Saya menyatakan bahwa data yang saya sampaikan adalah benar. Apabila di kemudian hari terbukti tidak benar, saya bersedia menerima sanksi sesuai ketentuan peraturan perundang-undangan yang berlaku.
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
