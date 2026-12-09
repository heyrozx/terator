import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPeminjamanBarangVariables = [
  LetterVariable(
      key: 'penerima',
      label: 'Penerima Surat',
      hint: 'mis. Ketua RW 05 / Kepala Sekolah'),
  LetterVariable(key: 'nama_instansi', label: 'Nama Instansi/Lembaga'),
  LetterVariable(key: 'keperluan', label: 'Keperluan'),
  LetterVariable(
      key: 'tanggal_pinjam',
      label: 'Tanggal Pinjam',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_kembali',
      label: 'Tanggal Kembali',
      type: LetterVariableType.date),
];

String suratPermohonanPeminjamanBarang(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Permohonan Peminjaman Barang</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'penerima', '... (Penerima Surat)')}
      <br>
      ${fillVar(vars, 'nama_instansi', '... (Nama Instansi/Lembaga)')}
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
      Bermaksud mengajukan permohonan peminjaman barang untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan)')}, dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="1" style="width:100%; border-collapse: collapse;">
        <tbody>
          <tr>
            <td style="text-align:center;"><b>No.</b></td>
            <td style="text-align:center; width: 100%"><b>Nama Barang</b></td>
            <td style="text-align:center; white-space: nowrap"><b>Jumlah</b></td>
          </tr>
          <tr>
            <td style="text-align:center;">1.</td>
            <td><b>... (Nama Barang)</b></td>
            <td style="text-align:center;"><b>... (Jumlah)</b></td>
          </tr>
          <tr>
            <td style="text-align:center;">2.</td>
            <td><b>... (Nama Barang)</b></td>
            <td style="text-align:center;"><b>... (Jumlah)</b></td>
          </tr>
          <tr>
            <td style="text-align:center;">3.</td>
            <td><b>... (Nama Barang)</b></td>
            <td style="text-align:center;"><b>... (Jumlah)</b></td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Barang tersebut akan kami pinjam mulai tanggal ${fillVar(vars, 'tanggal_pinjam', '... (Tanggal Pinjam)')} dan akan kami kembalikan paling lambat tanggal ${fillVar(vars, 'tanggal_kembali', '... (Tanggal Kembali)')}.
    </p>
    <p style="text-align: justify; ">
      Saya bersedia merawat barang yang dipinjam dengan baik dan mengembalikannya dalam keadaan utuh sesuai waktu yang disepakati. Apabila terjadi kerusakan atau kehilangan selama masa peminjaman, saya bersedia bertanggung jawab untuk memperbaiki atau menggantinya.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan bantuan Bapak/Ibu, saya ucapkan terima kasih.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">Peminjam,</span>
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
