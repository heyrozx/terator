import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanKlaimAsuransiKesehatanVariables = [
  LetterVariable(
      key: 'nama_perusahaan_asuransi', label: 'Nama Perusahaan Asuransi'),
  LetterVariable(key: 'nomor_polis', label: 'Nomor Polis'),
  LetterVariable(
      key: 'nama_tertanggung',
      label: 'Nama Tertanggung',
      hint: 'Nama pasien yang dirawat'),
  LetterVariable(key: 'nama_rumah_sakit', label: 'Nama Rumah Sakit/Klinik'),
  LetterVariable(
      key: 'tanggal_masuk',
      label: 'Tanggal Masuk',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_keluar',
      label: 'Tanggal Keluar',
      type: LetterVariableType.date),
  LetterVariable(key: 'diagnosis', label: 'Diagnosis'),
  LetterVariable(
      key: 'total_biaya',
      label: 'Total Biaya',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'rekening_tujuan',
      label: 'Rekening Tujuan Pembayaran Klaim',
      type: LetterVariableType.multiline,
      hint: 'Nama bank, nomor rekening, atas nama'),
];

String suratPermohonanKlaimAsuransiKesehatan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Bagian Klaim
      <br>
      ${fillVar(vars, 'nama_perusahaan_asuransi', '... (Nama Perusahaan Asuransi)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Klaim Asuransi Kesehatan</b></p>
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
            <td style="white-space: nowrap">Nama Pemegang Polis</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.name ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Polis</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_polis', '... (Nomor Polis)')}</td>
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
      Dengan ini mengajukan klaim penggantian biaya (reimbursement) atas perawatan tertanggung atas nama ${fillVar(vars, 'nama_tertanggung', '... (Nama Tertanggung)')} di ${fillVar(vars, 'nama_rumah_sakit', '... (Nama Rumah Sakit/Klinik)')} sejak tanggal ${fillVar(vars, 'tanggal_masuk', '... (Tanggal Masuk)')} sampai dengan ${fillVar(vars, 'tanggal_keluar', '... (Tanggal Keluar)')}, dengan diagnosis ${fillVar(vars, 'diagnosis', '... (Diagnosis)')} dan total biaya perawatan sebesar ${fillVar(vars, 'total_biaya', 'Rp ... (Total Biaya)', prefix: 'Rp ')}.
    </p>
    <p style="text-align: justify; ">
      Apabila klaim ini disetujui, mohon dana klaim ditransfer ke rekening berikut: ${fillVar(vars, 'rekening_tujuan', '... (Rekening Tujuan Pembayaran Klaim)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai kelengkapan, bersama ini saya lampirkan:
    </p>
    <ul>
      <li style="text-align: justify; ">Formulir klaim yang telah diisi lengkap</li>
      <li style="text-align: justify; ">Kwitansi asli dan rincian biaya perawatan</li>
      <li style="text-align: justify; ">Resume medis dari dokter yang merawat</li>
      <li style="text-align: justify; ">Hasil pemeriksaan penunjang (laboratorium, radiologi, dan lainnya)</li>
      <li style="text-align: justify; ">Fotokopi KTP pemegang polis dan kartu peserta asuransi</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan proses yang diberikan, saya ucapkan terima kasih.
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
