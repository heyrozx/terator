import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanKerjaSamaKegiatanVariables = [
  LetterVariable(
      key: 'nama_tujuan',
      label: 'Pimpinan yang Dituju',
      hint: 'mis. Pimpinan PT Maju Jaya / Redaksi Radio Suara Kota'),
  LetterVariable(key: 'nama_organisasi', label: 'Nama Organisasi/Panitia'),
  LetterVariable(key: 'nama_kegiatan', label: 'Nama Kegiatan'),
  LetterVariable(
      key: 'hari_tanggal',
      label: 'Hari/Tanggal',
      type: LetterVariableType.dateWithDay),
  LetterVariable(key: 'tempat', label: 'Tempat'),
  LetterVariable(
      key: 'bentuk_kerja_sama',
      label: 'Bentuk Kerja Sama',
      type: LetterVariableType.multiline,
      hint: 'mis. media partner, penyediaan konsumsi peserta'),
  LetterVariable(
      key: 'timbal_balik',
      label: 'Timbal Balik untuk Mitra',
      type: LetterVariableType.multiline,
      hint: 'mis. pencantuman logo pada spanduk dan publikasi'),
];

String suratPermohonanKerjaSamaKegiatan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Permohonan Kerja Sama Kegiatan</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_tujuan', '... (Pimpinan yang Dituju)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Dalam rangka menyelenggarakan kegiatan ${fillVar(vars, 'nama_kegiatan', '... (Nama Kegiatan)')}, kami dari ${fillVar(vars, 'nama_organisasi', '... (Nama Organisasi/Panitia)')} bermaksud mengajak Bapak/Ibu untuk menjalin kerja sama dalam penyelenggaraan kegiatan tersebut, yang akan dilaksanakan pada:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Hari/Tanggal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'hari_tanggal', '... (Hari/Tanggal)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tempat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tempat', '... (Tempat)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adapun bentuk kerja sama yang kami harapkan adalah ${fillVar(vars, 'bentuk_kerja_sama', '... (Bentuk Kerja Sama)')}. Sebagai bentuk timbal balik, kami menawarkan ${fillVar(vars, 'timbal_balik', '... (Timbal Balik untuk Mitra)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama surat ini kami lampirkan proposal kegiatan. Untuk informasi lebih lanjut, Bapak/Ibu dapat menghubungi kami melalui nomor telepon ${account?.telephone ?? ''} atau email ${account?.email ?? ''}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini kami sampaikan. Besar harapan kami kerja sama ini dapat terjalin dengan baik. Atas perhatian Bapak/Ibu, kami ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Hormat kami,</span>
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
              <br>
              <span style="white-space: nowrap">${account?.position ?? ''}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
