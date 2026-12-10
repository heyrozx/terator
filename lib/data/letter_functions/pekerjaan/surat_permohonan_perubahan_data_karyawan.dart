import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPerubahanDataKaryawanVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'jenis_data',
      label: 'Jenis Data yang Diubah',
      hint: 'mis. Nomor Rekening Gaji/Alamat/Status Pernikahan'),
  LetterVariable(
      key: 'data_lama', label: 'Data Lama', type: LetterVariableType.multiline),
  LetterVariable(
      key: 'data_baru', label: 'Data Baru', type: LetterVariableType.multiline),
  LetterVariable(
      key: 'alasan_perubahan',
      label: 'Alasan Perubahan',
      type: LetterVariableType.multiline,
      hint: 'mis. Pindah tempat tinggal'),
  LetterVariable(
      key: 'tanggal_berlaku',
      label: 'Berlaku Mulai Tanggal',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'dokumen_pendukung',
      label: 'Dokumen Pendukung',
      type: LetterVariableType.multiline,
      hint: 'mis. Fotokopi buku tabungan, KTP baru'),
];

String suratPermohonanPerubahanDataKaryawan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Permohonan Perubahan Data Karyawan</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pimpinan_hrd', '... (Nama Pimpinan/HRD)')}
      <br>
      ${fillVar(vars, 'nama_perusahaan', '... (Nama Perusahaan)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan hormat,</p>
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
            <td style="white-space: nowrap">NIK Karyawan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_karyawan', '... (NIK Karyawan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jabatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.position ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Divisi/Departemen</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'divisi', '... (Divisi/Departemen)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan perubahan data karyawan atas nama saya, yaitu data ${fillVar(vars, 'jenis_data', '... (Jenis Data yang Diubah)')}, dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Data Lama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'data_lama', '... (Data Lama)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Data Baru</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'data_baru', '... (Data Baru)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Perubahan ini saya ajukan karena ${fillVar(vars, 'alasan_perubahan', '... (Alasan Perubahan)')}. Saya memohon agar perubahan data tersebut dapat diberlakukan mulai tanggal ${fillVar(vars, 'tanggal_berlaku', '... (Berlaku Mulai Tanggal)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama surat ini saya lampirkan dokumen pendukung berupa ${fillVar(vars, 'dokumen_pendukung', '... (Dokumen Pendukung)')}. Saya menyatakan bahwa data baru yang saya sampaikan adalah benar dan dapat dipertanggungjawabkan.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan kebijaksanaan Bapak/Ibu, saya ucapkan terima kasih.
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
              <span style="white-space: nowrap">( ${account?.name ?? ''} )</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
