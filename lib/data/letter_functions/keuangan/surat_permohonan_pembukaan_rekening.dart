import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPembukaanRekeningVariables = [
  LetterVariable(key: 'nama_bank', label: 'Nama Bank'),
  LetterVariable(
      key: 'nama_cabang', label: 'Kantor Cabang', hint: 'mis. KCP Sudirman'),
  LetterVariable(key: 'nik', label: 'NIK', type: LetterVariableType.number),
  LetterVariable(key: 'pekerjaan', label: 'Pekerjaan'),
  LetterVariable(
      key: 'jenis_rekening',
      label: 'Jenis Rekening',
      type: LetterVariableType.choice,
      options: ['Tabungan', 'Giro', 'Deposito']),
  LetterVariable(
      key: 'tujuan_pembukaan',
      label: 'Tujuan Pembukaan Rekening',
      hint: 'mis. Menerima gaji/Menabung'),
  LetterVariable(
      key: 'setoran_awal',
      label: 'Setoran Awal',
      type: LetterVariableType.currency),
];

String suratPermohonanPembukaanRekening(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Pimpinan ${fillVar(vars, 'nama_bank', '... (Nama Bank)')}<br>${fillVar(vars, 'nama_cabang', '... (Kantor Cabang)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Perihal: <b>Permohonan Pembukaan Rekening</b></p>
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
            <td style="white-space: nowrap">Jenis Kelamin</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.gender ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan', '... (Pekerjaan)')}</td>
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
      Dengan ini mengajukan permohonan pembukaan rekening ${fillVar(vars, 'jenis_rekening', '... (Jenis Rekening)')} atas nama saya sendiri di ${fillVar(vars, 'nama_bank', '... (Nama Bank)')} ${fillVar(vars, 'nama_cabang', '... (Kantor Cabang)')}. Rekening tersebut akan saya gunakan untuk keperluan ${fillVar(vars, 'tujuan_pembukaan', '... (Tujuan Pembukaan Rekening)')}, dengan setoran awal sebesar ${fillVar(vars, 'setoran_awal', 'Rp ... (Setoran Awal)', prefix: 'Rp ')}.
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama surat ini saya lampirkan:
    </p>
    <ul>
      <li style="text-align: justify; ">Fotokopi Kartu Tanda Penduduk (KTP);</li>
      <li style="text-align: justify; ">Fotokopi Nomor Pokok Wajib Pajak (NPWP), apabila ada;</li>
      <li style="text-align: justify; ">Bukti setoran awal.</li>
    </ul>
    <p style="text-align: justify; ">
      Saya menyatakan bahwa data yang saya berikan adalah benar dan bersedia mematuhi seluruh ketentuan pembukaan serta penggunaan rekening yang berlaku di bank Bapak/Ibu.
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
