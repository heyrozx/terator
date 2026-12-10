import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPengaduanKaryawanVariables = [
  LetterVariable(key: 'nama_pimpinan_hrd', label: 'Nama Pimpinan/HRD'),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan'),
  LetterVariable(key: 'nik_karyawan', label: 'NIK Karyawan'),
  LetterVariable(key: 'divisi', label: 'Divisi/Departemen'),
  LetterVariable(
      key: 'pokok_pengaduan',
      label: 'Pokok Pengaduan',
      hint: 'mis. Perlakuan tidak menyenangkan di tempat kerja'),
  LetterVariable(
      key: 'pihak_teradu',
      label: 'Pihak yang Diadukan',
      hint: 'mis. Nama dan jabatan'),
  LetterVariable(
      key: 'waktu_kejadian',
      label: 'Waktu Kejadian',
      hint: 'mis. 3 s.d. 10 November 2026'),
  LetterVariable(
      key: 'uraian_kejadian',
      label: 'Uraian Kejadian',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'bukti_pendukung',
      label: 'Bukti Pendukung',
      type: LetterVariableType.multiline,
      hint: 'mis. Tangkapan layar percakapan, keterangan saksi'),
  LetterVariable(
      key: 'harapan_penyelesaian',
      label: 'Harapan Penyelesaian',
      type: LetterVariableType.multiline),
];

String suratPengaduanKaryawan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal&nbsp;&nbsp;&nbsp;&nbsp;: <b>Pengaduan Karyawan</b>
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
      Dengan ini menyampaikan pengaduan mengenai ${fillVar(vars, 'pokok_pengaduan', '... (Pokok Pengaduan)')} yang melibatkan ${fillVar(vars, 'pihak_teradu', '... (Pihak yang Diadukan)')}, yang terjadi pada ${fillVar(vars, 'waktu_kejadian', '... (Waktu Kejadian)')}.
    </p>
    <p style="text-align: justify; ">
      Adapun uraian kejadiannya adalah sebagai berikut: ${fillVar(vars, 'uraian_kejadian', '... (Uraian Kejadian)')}
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pemeriksaan, saya dapat menyampaikan bukti pendukung berupa ${fillVar(vars, 'bukti_pendukung', '... (Bukti Pendukung)')}.
    </p>
    <p style="text-align: justify; ">
      Saya berharap pihak perusahaan dapat menindaklanjuti pengaduan ini secara adil dan objektif, dengan harapan penyelesaian berupa ${fillVar(vars, 'harapan_penyelesaian', '... (Harapan Penyelesaian)')}. Saya juga memohon agar identitas saya dan isi pengaduan ini dijaga kerahasiaannya selama proses penanganan berlangsung.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pengaduan ini saya buat dengan sebenar-benarnya. Atas perhatian dan tindak lanjut Bapak/Ibu, saya ucapkan terima kasih.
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
