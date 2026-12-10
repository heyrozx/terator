import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPengunduranDiriKetuaRtVariables = [
  LetterVariable(key: 'nama_kepala_desa', label: 'Nama Kepala Desa/Lurah'),
  LetterVariable(key: 'desa_kelurahan', label: 'Desa/Kelurahan'),
  LetterVariable(key: 'rt_rw', label: 'RT/RW', hint: 'mis. RT 05 / RW 01'),
  LetterVariable(
      key: 'periode_jabatan', label: 'Periode Jabatan', hint: 'mis. 2024–2027'),
  LetterVariable(
      key: 'tanggal_berhenti',
      label: 'Tanggal Berhenti',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Pengunduran Diri',
      type: LetterVariableType.multiline,
      hint: 'mis. Pindah tempat tinggal / Alasan kesehatan'),
];

String suratPengunduranDiriKetuaRt(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal: <b>Pengunduran Diri sebagai Ketua ${fillVar(vars, 'rt_rw', '... (RT/RW)')}</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Kepala Desa/Lurah ${fillVar(vars, 'desa_kelurahan', '... (Desa/Kelurahan)')}
      <br>
      ${fillVar(vars, 'nama_kepala_desa', '... (Nama Kepala Desa/Lurah)')}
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
            <td style="white-space: nowrap">Tempat / Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jabatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">Ketua ${fillVar(vars, 'rt_rw', '... (RT/RW)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Periode Jabatan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'periode_jabatan', '... (Periode Jabatan)')}</td>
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
      Dengan ini menyatakan mengundurkan diri dari jabatan sebagai Ketua ${fillVar(vars, 'rt_rw', '... (RT/RW)')} Desa/Kelurahan ${fillVar(vars, 'desa_kelurahan', '... (Desa/Kelurahan)')} terhitung sejak tanggal ${fillVar(vars, 'tanggal_berhenti', '... (Tanggal Berhenti)')}. Pengunduran diri ini saya ajukan dengan alasan ${fillVar(vars, 'alasan', '... (Alasan Pengunduran Diri)')}.
    </p>
    <p style="text-align: justify; ">
      Saya bersedia menyerahkan seluruh arsip, inventaris, dan laporan keuangan RT kepada pengurus atau pejabat pengganti, serta membantu kelancaran proses pemilihan Ketua RT yang baru. Saya mengucapkan terima kasih atas kepercayaan dan kerja sama yang telah diberikan selama saya menjabat, dan mohon maaf apabila terdapat kekurangan.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pengunduran diri ini saya buat dengan sebenarnya, tanpa paksaan dari pihak mana pun.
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
