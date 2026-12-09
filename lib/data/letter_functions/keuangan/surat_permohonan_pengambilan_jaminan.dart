import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPengambilanJaminanVariables = [
  LetterVariable(key: 'nama_instansi', label: 'Nama Bank/Lembaga Pembiayaan'),
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(
      key: 'nomor_kontrak', label: 'Nomor Kontrak/Rekening Pinjaman'),
  LetterVariable(
      key: 'tanggal_pelunasan',
      label: 'Tanggal Pelunasan',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'dokumen_jaminan',
      label: 'Dokumen Jaminan',
      type: LetterVariableType.multiline,
      hint: 'mis. BPKB sepeda motor No. ... / Sertifikat Hak Milik No. ...'),
  LetterVariable(
      key: 'tanggal_pengambilan',
      label: 'Tanggal Pengambilan',
      type: LetterVariableType.dateWithDay),
];

String suratPermohonanPengambilanJaminan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Pimpinan ${fillVar(vars, 'nama_instansi', '... (Nama Bank/Lembaga Pembiayaan)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Pengambilan Dokumen Jaminan</b></p>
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
      Dengan ini memberitahukan bahwa seluruh kewajiban pinjaman saya pada ${fillVar(vars, 'nama_instansi', '... (Nama Bank/Lembaga Pembiayaan)')} dengan nomor kontrak tersebut di atas telah saya lunasi pada tanggal ${fillVar(vars, 'tanggal_pelunasan', '... (Tanggal Pelunasan)')}.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, saya memohon agar dokumen jaminan berupa ${fillVar(vars, 'dokumen_jaminan', '... (Dokumen Jaminan)')} dapat dikembalikan kepada saya. Rencananya dokumen tersebut akan saya ambil sendiri pada ${fillVar(vars, 'tanggal_pengambilan', '... (Tanggal Pengambilan)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai kelengkapan, bersama ini saya lampirkan:
    </p>
    <ul>
      <li style="text-align: justify; ">Bukti pelunasan pinjaman</li>
      <li style="text-align: justify; ">Fotokopi KTP (KTP asli akan ditunjukkan saat pengambilan)</li>
      <li style="text-align: justify; ">Bukti pembayaran angsuran terakhir</li>
    </ul>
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
