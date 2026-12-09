import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPemblokiranRekeningVariables = [
  LetterVariable(key: 'nama_bank', label: 'Nama Bank'),
  LetterVariable(key: 'cabang', label: 'Kantor Cabang'),
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(
      key: 'nomor_rekening',
      label: 'Nomor Rekening',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'barang_hilang',
      label: 'Barang yang Hilang',
      hint: 'mis. Kartu ATM dan buku tabungan'),
  LetterVariable(
      key: 'tanggal_kejadian',
      label: 'Tanggal Kejadian',
      type: LetterVariableType.date),
  LetterVariable(key: 'lokasi_kejadian', label: 'Lokasi Kejadian'),
  LetterVariable(
      key: 'kronologi',
      label: 'Kronologi Singkat',
      type: LetterVariableType.multiline,
      hint: 'mis. Dompet hilang saat berada di pasar'),
];

String suratPermohonanPemblokiranRekening(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Pimpinan ${fillVar(vars, 'nama_bank', '... (Nama Bank)')}
      <br>
      Kantor Cabang ${fillVar(vars, 'cabang', '... (Kantor Cabang)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Pemblokiran Rekening</b></p>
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
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini memberitahukan bahwa saya telah kehilangan ${fillVar(vars, 'barang_hilang', '... (Barang yang Hilang)')} pada tanggal ${fillVar(vars, 'tanggal_kejadian', '... (Tanggal Kejadian)')} di ${fillVar(vars, 'lokasi_kejadian', '... (Lokasi Kejadian)')}. Kronologi kejadiannya adalah sebagai berikut: ${fillVar(vars, 'kronologi', '... (Kronologi Singkat)')}.
    </p>
    <p style="text-align: justify; ">
      Untuk mencegah penyalahgunaan oleh pihak yang tidak bertanggung jawab, saya memohon agar rekening dan kartu yang terhubung dengan nomor rekening tersebut di atas segera diblokir, serta diterbitkan penggantinya sesuai ketentuan yang berlaku di ${fillVar(vars, 'nama_bank', '... (Nama Bank)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai kelengkapan, bersama ini saya lampirkan:
    </p>
    <ul>
      <li style="text-align: justify; ">Surat keterangan kehilangan dari kepolisian</li>
      <li style="text-align: justify; ">Fotokopi KTP</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya buat dengan sebenar-benarnya. Atas perhatian dan bantuan Bapak/Ibu, saya ucapkan terima kasih.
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
