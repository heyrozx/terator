import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanKlaimAsuransiKendaraanVariables = [
  LetterVariable(
      key: 'nama_perusahaan_asuransi', label: 'Nama Perusahaan Asuransi'),
  LetterVariable(key: 'nomor_polis', label: 'Nomor Polis'),
  LetterVariable(
      key: 'merek_kendaraan',
      label: 'Merek/Tipe Kendaraan',
      hint: 'mis. Toyota Avanza 1.3 G 2021'),
  LetterVariable(
      key: 'nomor_polisi', label: 'Nomor Polisi', hint: 'mis. B 1234 XYZ'),
  LetterVariable(
      key: 'tanggal_kejadian',
      label: 'Tanggal Kejadian',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'lokasi_kejadian',
      label: 'Lokasi Kejadian',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'kronologi',
      label: 'Kronologi Kejadian',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'uraian_kerusakan',
      label: 'Uraian Kerusakan/Kerugian',
      type: LetterVariableType.multiline,
      hint: 'mis. Bemper depan penyok dan lampu kanan pecah'),
];

String suratPermohonanKlaimAsuransiKendaraan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Pimpinan ${fillVar(vars, 'nama_perusahaan_asuransi', '... (Nama Perusahaan Asuransi)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Klaim Asuransi Kendaraan</b></p>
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
            <td style="white-space: nowrap">Nama Tertanggung</td>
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
      Dengan ini mengajukan permohonan klaim asuransi atas kendaraan yang dipertanggungkan pada ${fillVar(vars, 'nama_perusahaan_asuransi', '... (Nama Perusahaan Asuransi)')} dengan data sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Merek/Tipe Kendaraan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'merek_kendaraan', '... (Merek/Tipe Kendaraan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Nomor Polisi</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_polisi', '... (Nomor Polisi)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tanggal Kejadian</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tanggal_kejadian', '... (Tanggal Kejadian)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Lokasi Kejadian</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'lokasi_kejadian', '... (Lokasi Kejadian)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adapun kronologi kejadiannya adalah sebagai berikut: ${fillVar(vars, 'kronologi', '... (Kronologi Kejadian)')}
    </p>
    <p style="text-align: justify; ">
      Akibat kejadian tersebut, kendaraan mengalami kerusakan/kerugian berupa ${fillVar(vars, 'uraian_kerusakan', '... (Uraian Kerusakan/Kerugian)')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai kelengkapan klaim, bersama surat ini saya lampirkan:
    </p>
    <ul>
      <li style="text-align: justify; ">Fotokopi polis asuransi;</li>
      <li style="text-align: justify; ">Fotokopi KTP, SIM pengemudi, dan STNK kendaraan;</li>
      <li style="text-align: justify; ">Surat keterangan kepolisian (apabila diperlukan);</li>
      <li style="text-align: justify; ">Foto kerusakan kendaraan.</li>
    </ul>
    <p style="text-align: justify; ">
      Saya menyatakan bahwa keterangan di atas adalah benar dan bersedia memberikan keterangan tambahan apabila diperlukan. Besar harapan saya agar klaim ini dapat segera diproses sesuai ketentuan polis yang berlaku.
    </p>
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
