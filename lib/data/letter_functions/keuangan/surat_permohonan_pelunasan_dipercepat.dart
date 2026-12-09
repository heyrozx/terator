import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPelunasanDipercepatVariables = [
  LetterVariable(key: 'nama_instansi', label: 'Nama Bank/Lembaga Pembiayaan'),
  LetterVariable(
      key: 'nomor_kontrak', label: 'Nomor Kontrak/Rekening Pinjaman'),
  LetterVariable(
      key: 'jenis_pinjaman',
      label: 'Jenis Pinjaman',
      hint: 'mis. Kredit Kendaraan Bermotor'),
  LetterVariable(
      key: 'sisa_tenor',
      label: 'Sisa Tenor (Bulan)',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'tanggal_rencana_pelunasan',
      label: 'Tanggal Rencana Pelunasan',
      type: LetterVariableType.date),
];

String suratPermohonanPelunasanDipercepat(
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
    <p>Perihal: <b>Permohonan Pelunasan Dipercepat</b></p>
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
          <tr>
            <td style="white-space: nowrap">Email</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.email ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adalah debitur ${fillVar(vars, 'nama_instansi', '... (Nama Bank/Lembaga Pembiayaan)')} dengan fasilitas ${fillVar(vars, 'jenis_pinjaman', '... (Jenis Pinjaman)')} yang saat ini masih memiliki sisa tenor ${fillVar(vars, 'sisa_tenor', '... (Sisa Tenor (Bulan))')} bulan. Dengan ini saya bermaksud untuk melunasi seluruh sisa pinjaman lebih awal (pelunasan dipercepat) pada tanggal ${fillVar(vars, 'tanggal_rencana_pelunasan', '... (Tanggal Rencana Pelunasan)')}.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, saya memohon agar dapat diberikan:
    </p>
    <ul>
      <li style="text-align: justify; ">Rincian sisa pokok pinjaman, bunga berjalan, serta biaya penalti pelunasan dipercepat (apabila ada) per tanggal rencana pelunasan;</li>
      <li style="text-align: justify; ">Nomor rekening tujuan pembayaran pelunasan;</li>
      <li style="text-align: justify; ">Surat keterangan lunas dan pengembalian dokumen jaminan setelah pelunasan dilakukan.</li>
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
