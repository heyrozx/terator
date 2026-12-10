import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanRekeningKoranVariables = [
  LetterVariable(key: 'nama_bank', label: 'Nama Bank'),
  LetterVariable(
      key: 'nama_cabang', label: 'Kantor Cabang', hint: 'mis. KCP Sudirman'),
  LetterVariable(
      key: 'nomor_rekening',
      label: 'Nomor Rekening',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'periode_awal',
      label: 'Periode Awal',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'periode_akhir',
      label: 'Periode Akhir',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      hint: 'mis. Pengajuan KPR/Pengajuan visa'),
];

String suratPermohonanRekeningKoran(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Pimpinan ${fillVar(vars, 'nama_bank', '... (Nama Bank)')}<br>${fillVar(vars, 'nama_cabang', '... (Kantor Cabang)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Rekening Koran</b></p>
    <p><br></p>
    <p style="text-align: justify; ">
      Dengan Hormat,
    </p>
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
            <td style="white-space: nowrap">Nomor Rekening</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_rekening', '... (Nomor Rekening)')}</td>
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
          <tr>
            <td style="white-space: nowrap">Email</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.email ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adalah nasabah ${fillVar(vars, 'nama_bank', '... (Nama Bank)')} ${fillVar(vars, 'nama_cabang', '... (Kantor Cabang)')}. Dengan ini saya mengajukan permohonan pencetakan rekening koran (mutasi rekening) atas rekening tersebut di atas untuk periode ${fillVar(vars, 'periode_awal', '... (Periode Awal)')} sampai dengan ${fillVar(vars, 'periode_akhir', '... (Periode Akhir)')}.
    </p>
    <p style="text-align: justify; ">
      Rekening koran tersebut akan saya gunakan untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan)')}. Saya mohon agar dokumen dapat diberikan cap dan tanda tangan petugas bank yang berwenang, serta bersedia menanggung biaya administrasi sesuai ketentuan yang berlaku.
    </p>
    <p style="text-align: justify; ">
      Sebagai kelengkapan, bersama surat ini saya lampirkan fotokopi Kartu Tanda Penduduk (KTP) dan buku tabungan.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan kerja sama Bapak/Ibu, saya ucapkan terima kasih.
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
