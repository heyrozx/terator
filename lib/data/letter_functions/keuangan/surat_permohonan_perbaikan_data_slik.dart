import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPerbaikanDataSlikVariables = [
  LetterVariable(key: 'nama_lembaga', label: 'Nama Bank/Lembaga Pelapor'),
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(
      key: 'nomor_fasilitas', label: 'Nomor Rekening/Kontrak Fasilitas'),
  LetterVariable(
      key: 'data_tercatat',
      label: 'Data yang Tercatat di SLIK',
      type: LetterVariableType.multiline,
      hint: 'mis. Kolektibilitas 5 (Macet) per Maret 2026'),
  LetterVariable(
      key: 'data_seharusnya',
      label: 'Data yang Seharusnya',
      type: LetterVariableType.multiline,
      hint: 'mis. Lunas sejak 10 Januari 2026'),
];

String suratPermohonanPerbaikanDataSlik(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Pimpinan ${fillVar(vars, 'nama_lembaga', '... (Nama Bank/Lembaga Pelapor)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Perbaikan Data SLIK</b></p>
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
            <td style="white-space: nowrap">Tempat / Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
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
      Adalah debitur/mantan debitur ${fillVar(vars, 'nama_lembaga', '... (Nama Bank/Lembaga Pelapor)')} dengan nomor rekening/kontrak fasilitas ${fillVar(vars, 'nomor_fasilitas', '... (Nomor Rekening/Kontrak Fasilitas)')}. Berdasarkan hasil informasi debitur (iDeb) Sistem Layanan Informasi Keuangan (SLIK) Otoritas Jasa Keuangan, terdapat data fasilitas atas nama saya yang tidak sesuai dengan keadaan sebenarnya, yaitu:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Data Tercatat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'data_tercatat', '... (Data yang Tercatat di SLIK)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Data Seharusnya</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'data_seharusnya', '... (Data yang Seharusnya)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, saya memohon agar ${fillVar(vars, 'nama_lembaga', '... (Nama Bank/Lembaga Pelapor)')} selaku pelapor dapat melakukan pengkinian dan perbaikan data pada SLIK sesuai dengan keadaan yang sebenarnya.
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama surat ini saya lampirkan:
    </p>
    <ul>
      <li style="text-align: justify; ">Fotokopi Kartu Tanda Penduduk (KTP);</li>
      <li style="text-align: justify; ">Hasil cetak iDeb SLIK terbaru;</li>
      <li style="text-align: justify; ">Bukti pendukung, seperti surat keterangan lunas atau bukti pembayaran.</li>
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
