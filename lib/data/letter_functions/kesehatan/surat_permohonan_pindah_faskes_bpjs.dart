import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPindahFaskesBpjsVariables = [
  LetterVariable(
      key: 'kantor_cabang_bpjs',
      label: 'Kantor Cabang BPJS Kesehatan',
      hint: 'mis. Kota Surabaya'),
  LetterVariable(
      key: 'nomor_kartu_bpjs',
      label: 'Nomor Kartu BPJS/KIS',
      type: LetterVariableType.number),
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(
      key: 'faskes_lama',
      label: 'Faskes Tingkat Pertama Saat Ini',
      hint: 'mis. Puskesmas Gubeng'),
  LetterVariable(
      key: 'faskes_baru',
      label: 'Faskes Tingkat Pertama Tujuan',
      hint: 'mis. Klinik Pratama Sehat Sentosa'),
  LetterVariable(
      key: 'alasan',
      label: 'Alasan Pindah',
      type: LetterVariableType.multiline,
      hint: 'mis. Pindah domisili sehingga lokasi faskes terlalu jauh'),
];

String suratPermohonanPindahFaskesBpjs(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Kepala BPJS Kesehatan Kantor Cabang ${fillVar(vars, 'kantor_cabang_bpjs', '... (Kantor Cabang BPJS Kesehatan)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Pindah Fasilitas Kesehatan Tingkat Pertama</b></p>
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
            <td style="white-space: nowrap">No. Kartu BPJS/KIS</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_kartu_bpjs', '... (Nomor Kartu BPJS/KIS)')}</td>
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
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adalah peserta Jaminan Kesehatan Nasional yang saat ini terdaftar di Fasilitas Kesehatan Tingkat Pertama (FKTP) ${fillVar(vars, 'faskes_lama', '... (Faskes Tingkat Pertama Saat Ini)')}. Dengan ini saya mengajukan permohonan pindah FKTP ke ${fillVar(vars, 'faskes_baru', '... (Faskes Tingkat Pertama Tujuan)')}, dengan alasan ${fillVar(vars, 'alasan', '... (Alasan Pindah)')}.
    </p>
    <p style="text-align: justify; ">
      Saya memahami bahwa perpindahan FKTP mengikuti ketentuan yang berlaku di BPJS Kesehatan, termasuk ketentuan masa terdaftar minimal di FKTP sebelumnya.
    </p>
    <p style="text-align: justify; ">
      Sebagai kelengkapan, bersama ini saya lampirkan:
    </p>
    <ul>
      <li style="text-align: justify; ">Fotokopi KTP</li>
      <li style="text-align: justify; ">Fotokopi Kartu Keluarga</li>
      <li style="text-align: justify; ">Fotokopi kartu BPJS Kesehatan/KIS</li>
    </ul>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan bantuan Bapak/Ibu, saya ucapkan terima kasih.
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
