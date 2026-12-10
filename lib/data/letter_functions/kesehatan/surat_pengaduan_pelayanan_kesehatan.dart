import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPengaduanPelayananKesehatanVariables = [
  LetterVariable(
      key: 'nama_fasilitas_kesehatan',
      label: 'Nama Rumah Sakit/Puskesmas/Klinik'),
  LetterVariable(
      key: 'tanggal_kejadian',
      label: 'Tanggal Kejadian',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'unit_layanan',
      label: 'Unit Layanan',
      hint: 'mis. IGD / Poli Penyakit Dalam / Rawat Inap'),
  LetterVariable(
      key: 'kronologi',
      label: 'Kronologi Kejadian',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'harapan',
      label: 'Tindak Lanjut yang Diharapkan',
      type: LetterVariableType.multiline,
      hint: 'mis. klarifikasi dan perbaikan pelayanan'),
];

String suratPengaduanPelayananKesehatan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Direktur/Kepala
      <br>
      ${fillVar(vars, 'nama_fasilitas_kesehatan', '... (Nama Rumah Sakit/Puskesmas/Klinik)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Dengan Hormat,
    </p>
    <p>
      Perihal: <b>Pengaduan Pelayanan Kesehatan</b>
    </p>
    <p><br></p>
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
          <tr>
            <td style="white-space: nowrap">Email</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.email ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini menyampaikan pengaduan atas pelayanan kesehatan yang saya terima di ${fillVar(vars, 'unit_layanan', '... (Unit Layanan)')} ${fillVar(vars, 'nama_fasilitas_kesehatan', '... (Nama Rumah Sakit/Puskesmas/Klinik)')} pada hari ${fillVar(vars, 'tanggal_kejadian', '... (Tanggal Kejadian)')}. Adapun kronologi kejadiannya sebagai berikut:
    </p>
    <p style="text-align: justify; ">
      ${fillVar(vars, 'kronologi', '... (Kronologi Kejadian)')}
    </p>
    <p style="text-align: justify; ">
      Atas kejadian tersebut, saya berharap pihak manajemen dapat memberikan tindak lanjut berupa ${fillVar(vars, 'harapan', '... (Tindak Lanjut yang Diharapkan)')}, agar pelayanan ke depannya menjadi lebih baik. Saya bersedia memberikan keterangan tambahan apabila diperlukan.
    </p>
    <p style="text-align: justify; ">
      Demikian surat pengaduan ini saya sampaikan. Atas perhatian dan tanggapan Bapak/Ibu, saya ucapkan terima kasih.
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
