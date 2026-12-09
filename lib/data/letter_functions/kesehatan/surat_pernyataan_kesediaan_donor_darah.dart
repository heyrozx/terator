import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPernyataanKesediaanDonorDarahVariables = [
  LetterVariable(
      key: 'golongan_darah',
      label: 'Golongan Darah',
      type: LetterVariableType.choice,
      options: ['A', 'B', 'AB', 'O']),
  LetterVariable(
      key: 'rhesus',
      label: 'Rhesus',
      type: LetterVariableType.choice,
      options: ['Positif (+)', 'Negatif (-)']),
  LetterVariable(
      key: 'nama_penerima',
      label: 'Penerima/Kegiatan Donor',
      hint: 'mis. Pasien a.n. Budi Santoso / Kegiatan Donor Darah RW 05'),
  LetterVariable(
      key: 'tempat_donor',
      label: 'Tempat Donor',
      hint: 'mis. UDD PMI Kota Bandung'),
  LetterVariable(
      key: 'tanggal_donor',
      label: 'Tanggal Donor',
      type: LetterVariableType.dateWithDay),
];

String suratPernyataanKesediaanDonorDarah(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERNYATAAN KESEDIAAN DONOR DARAH</b>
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
            <td style="white-space: nowrap">Tempat / Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jenis Kelamin</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.gender ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Golongan Darah</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'golongan_darah', '... (Golongan Darah)')} Rhesus ${fillVar(vars, 'rhesus', '... (Rhesus)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tinggi / Berat Badan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.heightOrWeight ?? ''}</td>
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
      Dengan ini menyatakan bersedia secara sukarela mendonorkan darah saya untuk ${fillVar(vars, 'nama_penerima', '... (Penerima/Kegiatan Donor)')}, yang akan dilaksanakan di ${fillVar(vars, 'tempat_donor', '... (Tempat Donor)')} pada ${fillVar(vars, 'tanggal_donor', '... (Tanggal Donor)')}.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, saya menyatakan bahwa:
    </p>
    <ul>
      <li style="text-align: justify; ">Saya dalam keadaan sehat jasmani dan rohani serta tidak sedang mengonsumsi obat-obatan atau antibiotik.</li>
      <li style="text-align: justify; ">Sepengetahuan saya, saya tidak mengidap penyakit yang dapat menular melalui darah seperti hepatitis B, hepatitis C, HIV/AIDS, maupun sifilis.</li>
      <li style="text-align: justify; ">Saya tidak melakukan donor darah dalam kurun waktu dua bulan terakhir.</li>
      <li style="text-align: justify; ">Saya bersedia mengikuti pemeriksaan dan prosedur yang ditetapkan oleh petugas, dan tidak meminta imbalan dalam bentuk apa pun.</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat pernyataan ini saya buat dengan sebenar-benarnya, dalam keadaan sadar dan tanpa paksaan dari pihak manapun.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Yang menyatakan,</span>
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
