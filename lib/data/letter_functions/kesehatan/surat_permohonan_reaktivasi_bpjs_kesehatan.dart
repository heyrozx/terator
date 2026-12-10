import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanReaktivasiBpjsKesehatanVariables = [
  LetterVariable(
      key: 'nama_kantor_bpjs',
      label: 'Nama Kantor BPJS Kesehatan',
      hint: 'mis. Kantor Cabang BPJS Kesehatan Bandung'),
  LetterVariable(
      key: 'nomor_kartu_bpjs',
      label: 'Nomor Kartu BPJS Kesehatan',
      type: LetterVariableType.number),
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(
      key: 'jenis_kepesertaan',
      label: 'Jenis Kepesertaan',
      type: LetterVariableType.choice,
      options: [
        'PBPU/Mandiri',
        'PPU/Pekerja Penerima Upah',
        'PBI',
        'Bukan Pekerja'
      ]),
  LetterVariable(
      key: 'alasan_nonaktif',
      label: 'Alasan Kepesertaan Nonaktif',
      type: LetterVariableType.multiline,
      hint: 'mis. tunggakan iuran / berhenti bekerja dari perusahaan'),
];

String suratPermohonanReaktivasiBpjsKesehatan(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Kepala Kantor BPJS Kesehatan
      <br>
      ${fillVar(vars, 'nama_kantor_bpjs', '... (Nama Kantor BPJS Kesehatan)')}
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
            <td style="white-space: nowrap">No. Kartu BPJS</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nomor_kartu_bpjs', '... (Nomor Kartu BPJS Kesehatan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jenis Kepesertaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jenis_kepesertaan', '... (Jenis Kepesertaan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Dengan ini mengajukan permohonan pengaktifan kembali (reaktivasi) kepesertaan BPJS Kesehatan saya yang saat ini berstatus nonaktif. Status nonaktif tersebut disebabkan oleh ${fillVar(vars, 'alasan_nonaktif', '... (Alasan Kepesertaan Nonaktif)')}.
    </p>
    <p style="text-align: justify; ">
      Saya bersedia memenuhi seluruh kewajiban yang berlaku, termasuk melunasi tunggakan iuran apabila ada, serta melengkapi dokumen persyaratan berupa fotokopi KTP, Kartu Keluarga, dan kartu BPJS Kesehatan sebagaimana terlampir.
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
