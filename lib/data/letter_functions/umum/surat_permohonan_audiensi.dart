import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanAudiensiVariables = [
  LetterVariable(
      key: 'jabatan_penerima',
      label: 'Jabatan Penerima',
      hint: 'mis. Bupati Bogor / Kepala Dinas Pendidikan'),
  LetterVariable(key: 'nama_instansi', label: 'Nama Instansi'),
  LetterVariable(
      key: 'mewakili',
      label: 'Mewakili',
      hint: 'mis. Karang Taruna RW 05 / pribadi'),
  LetterVariable(
      key: 'topik_audiensi',
      label: 'Topik Audiensi',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'tujuan_audiensi',
      label: 'Tujuan Audiensi',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'usulan_hari_tanggal',
      label: 'Usulan Hari/Tanggal',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'usulan_waktu', label: 'Usulan Waktu', hint: 'mis. 09.00 WIB'),
  LetterVariable(
      key: 'jumlah_peserta',
      label: 'Jumlah Peserta',
      type: LetterVariableType.number),
];

String suratPermohonanAudiensi(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Permohonan Audiensi</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'jabatan_penerima', '... (Jabatan Penerima)')}
      <br>
      ${fillVar(vars, 'nama_instansi', '... (Nama Instansi)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p style="text-align: justify; ">Dengan Hormat,</p>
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
            <td style="white-space: nowrap">Mewakili</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'mewakili', '... (Mewakili)')}</td>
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
      Dengan ini mengajukan permohonan untuk dapat beraudiensi dengan Bapak/Ibu guna membahas ${fillVar(vars, 'topik_audiensi', '... (Topik Audiensi)')}.
    </p>
    <p style="text-align: justify; ">
      Adapun tujuan audiensi ini adalah ${fillVar(vars, 'tujuan_audiensi', '... (Tujuan Audiensi)')}. Kami berharap pertemuan ini dapat menjadi sarana penyampaian aspirasi sekaligus mendapatkan arahan dari Bapak/Ibu.
    </p>
    <p style="text-align: justify; ">
      Apabila berkenan, kami mengusulkan audiensi dilaksanakan pada:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Hari/Tanggal</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'usulan_hari_tanggal', '... (Usulan Hari/Tanggal)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Waktu</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'usulan_waktu', '... (Usulan Waktu)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Jumlah Peserta</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jumlah_peserta', '... (Jumlah Peserta)', suffix: ' orang')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Namun demikian, waktu pelaksanaan sepenuhnya kami serahkan kepada kebijakan dan kesediaan Bapak/Ibu. Konfirmasi dapat disampaikan melalui nomor telepon atau email yang tercantum di atas.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian dan kesediaan Bapak/Ibu, saya ucapkan terima kasih.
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
