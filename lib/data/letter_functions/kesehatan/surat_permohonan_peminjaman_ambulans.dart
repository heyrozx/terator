import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPeminjamanAmbulansVariables = [
  LetterVariable(
      key: 'nama_instansi',
      label: 'Nama Instansi Pemilik Ambulans',
      hint: 'mis. Puskesmas Kecamatan / PMI Kabupaten'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      type: LetterVariableType.multiline,
      hint: 'mis. mengantar pasien rujukan / siaga kegiatan jalan sehat'),
  LetterVariable(key: 'nama_pasien', label: 'Nama Pasien/Kegiatan'),
  LetterVariable(
      key: 'tanggal_penggunaan',
      label: 'Tanggal Penggunaan',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'waktu', label: 'Waktu Penjemputan', hint: 'mis. 07.00 WIB'),
  LetterVariable(
      key: 'lokasi_penjemputan',
      label: 'Lokasi Penjemputan',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'tujuan', label: 'Tujuan', type: LetterVariableType.multiline),
];

String suratPermohonanPeminjamanAmbulans(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Pimpinan
      <br>
      ${fillVar(vars, 'nama_instansi', '... (Nama Instansi Pemilik Ambulans)')}
      <br>
      di Tempat
    </p>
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
      Dengan ini mengajukan permohonan peminjaman kendaraan ambulans untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan)')} atas nama/kegiatan ${fillVar(vars, 'nama_pasien', '... (Nama Pasien/Kegiatan)')}, dengan rincian sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Hari, Tanggal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_penggunaan', '... (Tanggal Penggunaan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Waktu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'waktu', '... (Waktu Penjemputan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Lokasi Jemput</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'lokasi_penjemputan', '... (Lokasi Penjemputan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tujuan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tujuan', '... (Tujuan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Saya bersedia mematuhi ketentuan peminjaman yang berlaku, termasuk menanggung biaya operasional apabila dipersyaratkan oleh instansi.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya buat. Atas perhatian dan bantuan Bapak/Ibu, saya ucapkan terima kasih.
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
