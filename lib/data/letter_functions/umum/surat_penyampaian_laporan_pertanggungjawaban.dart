import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPenyampaianLaporanPertanggungjawabanVariables =
    [
  LetterVariable(
      key: 'nama_tujuan',
      label: 'Penerima Laporan',
      hint: 'mis. Kepala Desa Sukamaju / Pimpinan CV Berkah'),
  LetterVariable(key: 'nama_organisasi', label: 'Nama Organisasi/Panitia'),
  LetterVariable(key: 'nama_kegiatan', label: 'Nama Kegiatan'),
  LetterVariable(
      key: 'tanggal_kegiatan',
      label: 'Tanggal Kegiatan',
      type: LetterVariableType.date),
  LetterVariable(key: 'tempat', label: 'Tempat Kegiatan'),
];

String suratPenyampaianLaporanPertanggungjawaban(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Penyampaian Laporan Pertanggungjawaban</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_tujuan', '... (Penerima Laporan)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
    <p style="text-align: justify; ">
      Kami dari ${fillVar(vars, 'nama_organisasi', '... (Nama Organisasi/Panitia)')} menyampaikan terima kasih atas dukungan yang telah Bapak/Ibu berikan sehingga kegiatan ${fillVar(vars, 'nama_kegiatan', '... (Nama Kegiatan)')} telah terlaksana dengan baik pada tanggal ${fillVar(vars, 'tanggal_kegiatan', '... (Tanggal Kegiatan)')} bertempat di ${fillVar(vars, 'tempat', '... (Tempat Kegiatan)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai bentuk pertanggungjawaban, bersama surat ini kami sampaikan Laporan Pertanggungjawaban (LPJ) kegiatan tersebut yang memuat:
    </p>
    <ul>
      <li>Laporan pelaksanaan kegiatan</li>
      <li>Laporan penggunaan dana beserta bukti pengeluaran</li>
      <li>Dokumentasi kegiatan</li>
    </ul>
    <p style="text-align: justify; ">
      Kami berharap laporan ini dapat diterima dan menjadi bahan evaluasi bersama. Apabila terdapat hal yang perlu dijelaskan lebih lanjut, Bapak/Ibu dapat menghubungi kami melalui nomor telepon ${account?.telephone ?? ''}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat ini kami sampaikan. Atas perhatian dan kerja sama Bapak/Ibu, kami ucapkan terima kasih.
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
