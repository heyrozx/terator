import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanRestrukturisasiKreditVariables = [
  LetterVariable(key: 'nama_bank', label: 'Nama Bank/Lembaga Pembiayaan'),
  LetterVariable(key: 'cabang', label: 'Kantor Cabang'),
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(
      key: 'nomor_kontrak', label: 'Nomor Kontrak/Rekening Pinjaman'),
  LetterVariable(
      key: 'jenis_kredit',
      label: 'Jenis Kredit',
      hint: 'mis. KPR/KTA/Kredit Kendaraan'),
  LetterVariable(
      key: 'plafon_kredit',
      label: 'Plafon Kredit',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'angsuran_saat_ini',
      label: 'Angsuran Saat Ini',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'sejak_bulan', label: 'Sejak Bulan', hint: 'mis. Maret 2026'),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Penurunan Kemampuan Bayar',
      type: LetterVariableType.multiline,
      hint: 'mis. Pemutusan hubungan kerja / usaha menurun'),
  LetterVariable(
      key: 'bentuk_restrukturisasi',
      label: 'Bentuk Restrukturisasi',
      type: LetterVariableType.choice,
      options: [
        'perpanjangan jangka waktu kredit',
        'penurunan suku bunga',
        'penundaan pembayaran pokok',
        'pengurangan besar angsuran'
      ]),
  LetterVariable(
      key: 'angsuran_diajukan',
      label: 'Angsuran yang Diajukan',
      type: LetterVariableType.currency),
];

String suratPermohonanRestrukturisasiKredit(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Pimpinan ${fillVar(vars, 'nama_bank', '... (Nama Bank/Lembaga Pembiayaan)')}
      <br>
      Kantor Cabang ${fillVar(vars, 'cabang', '... (Kantor Cabang)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Restrukturisasi Kredit</b></p>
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
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik', '... (NIK)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Kontrak/Rekening</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_kontrak', '... (Nomor Kontrak/Rekening Pinjaman)')}</td>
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
      Adalah debitur ${fillVar(vars, 'nama_bank', '... (Nama Bank/Lembaga Pembiayaan)')} dengan fasilitas ${fillVar(vars, 'jenis_kredit', '... (Jenis Kredit)')} dengan plafon sebesar ${fillVar(vars, 'plafon_kredit', 'Rp ... (Plafon Kredit)', prefix: 'Rp ')} dan angsuran saat ini sebesar ${fillVar(vars, 'angsuran_saat_ini', 'Rp ... (Angsuran Saat Ini)', prefix: 'Rp ')} per bulan. Selama ini saya selalu berusaha memenuhi kewajiban pembayaran angsuran tepat waktu.
    </p>
    <p style="text-align: justify; ">
      Namun sejak ${fillVar(vars, 'sejak_bulan', '... (Sejak Bulan)')}, kondisi keuangan saya mengalami penurunan yang disebabkan oleh ${fillVar(vars, 'alasan', '... (Alasan Penurunan Kemampuan Bayar)')}, sehingga saya mengalami kesulitan untuk membayar angsuran sesuai jadwal yang telah disepakati.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, dengan ini saya mengajukan permohonan restrukturisasi kredit berupa ${fillVar(vars, 'bentuk_restrukturisasi', '... (Bentuk Restrukturisasi)')}, dengan harapan besar angsuran dapat disesuaikan menjadi ${fillVar(vars, 'angsuran_diajukan', 'Rp ... (Angsuran yang Diajukan)', prefix: 'Rp ')} per bulan sesuai kemampuan saya saat ini. Saya tetap berkomitmen untuk menyelesaikan seluruh kewajiban saya hingga lunas.
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama ini saya lampirkan:
    </p>
    <ul>
      <li style="text-align: justify; ">Fotokopi KTP dan Kartu Keluarga</li>
      <li style="text-align: justify; ">Fotokopi perjanjian kredit</li>
      <li style="text-align: justify; ">Bukti penurunan penghasilan (slip gaji, surat keterangan PHK, atau laporan usaha)</li>
      <li style="text-align: justify; ">Rekening koran/mutasi rekening 3 bulan terakhir</li>
    </ul>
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
