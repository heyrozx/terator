import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPencairanJhtVariables = [
  LetterVariable(
      key: 'kantor_cabang',
      label: 'Kantor Cabang BPJS Ketenagakerjaan',
      hint: 'mis. Kantor Cabang Jakarta Salemba'),
  LetterVariable(key: 'nomor_kpj', label: 'Nomor Kartu Peserta (KPJ)'),
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(key: 'nama_perusahaan', label: 'Nama Perusahaan Terakhir'),
  LetterVariable(
      key: 'tanggal_berhenti',
      label: 'Tanggal Berhenti Bekerja',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'alasan_pencairan',
      label: 'Alasan Pencairan',
      type: LetterVariableType.choice,
      options: [
        'mengundurkan diri',
        'pemutusan hubungan kerja',
        'memasuki usia pensiun',
        'berakhirnya kontrak kerja'
      ]),
  LetterVariable(key: 'nama_bank', label: 'Nama Bank'),
  LetterVariable(
      key: 'nomor_rekening',
      label: 'Nomor Rekening',
      type: LetterVariableType.number),
];

String suratPermohonanPencairanJht(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Kepala BPJS Ketenagakerjaan<br>${fillVar(vars, 'kantor_cabang', '... (Kantor Cabang BPJS Ketenagakerjaan)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Pencairan Jaminan Hari Tua (JHT)</b></p>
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
            <td style="white-space: nowrap">Nomor KPJ</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_kpj', '... (Nomor Kartu Peserta (KPJ))')}</td>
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
      Adalah peserta BPJS Ketenagakerjaan yang sebelumnya bekerja di ${fillVar(vars, 'nama_perusahaan', '... (Nama Perusahaan Terakhir)')} dan telah berhenti bekerja sejak tanggal ${fillVar(vars, 'tanggal_berhenti', '... (Tanggal Berhenti Bekerja)')} karena ${fillVar(vars, 'alasan_pencairan', '... (Alasan Pencairan)')}.
    </p>
    <p style="text-align: justify; ">
      Sehubungan dengan hal tersebut, saya mengajukan permohonan pencairan seluruh saldo Jaminan Hari Tua (JHT) atas nama saya. Saya mohon agar dana tersebut dapat ditransfer ke rekening ${fillVar(vars, 'nama_bank', '... (Nama Bank)')} nomor ${fillVar(vars, 'nomor_rekening', '... (Nomor Rekening)')} atas nama ${account?.name ?? ''}.
    </p>
    <p style="text-align: justify; ">
      Sebagai kelengkapan, bersama surat ini saya lampirkan:
    </p>
    <ul>
      <li style="text-align: justify; ">Kartu peserta BPJS Ketenagakerjaan;</li>
      <li style="text-align: justify; ">Fotokopi KTP dan Kartu Keluarga;</li>
      <li style="text-align: justify; ">Surat keterangan berhenti bekerja (paklaring) dari perusahaan;</li>
      <li style="text-align: justify; ">Fotokopi buku tabungan.</li>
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
