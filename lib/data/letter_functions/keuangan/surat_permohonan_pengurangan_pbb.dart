import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanPenguranganPbbVariables = [
  LetterVariable(
      key: 'nama_instansi',
      label: 'Nama Instansi',
      hint: 'mis. Badan Pendapatan Daerah Kota Bandung'),
  LetterVariable(key: 'nop', label: 'Nomor Objek Pajak (NOP)'),
  LetterVariable(
      key: 'tahun_pajak',
      label: 'Tahun Pajak',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'letak_objek',
      label: 'Letak Objek Pajak',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'pbb_terutang',
      label: 'PBB Terutang',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'alasan_pengurangan',
      label: 'Alasan Pengurangan',
      type: LetterVariableType.multiline,
      hint: 'mis. Penghasilan menurun karena usia lanjut'),
];

String suratPermohonanPenguranganPbb(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      Kepala ${fillVar(vars, 'nama_instansi', '... (Nama Instansi)')}
      <br>
      di Tempat
    </p>
    <p><br></p>
    <p>Lampiran: 1 (satu) berkas</p>
    <p>Perihal: <b>Permohonan Pengurangan PBB</b></p>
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
            <td style="white-space: nowrap">Nama Wajib Pajak</td>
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
      Dengan ini mengajukan permohonan pengurangan Pajak Bumi dan Bangunan (PBB) atas objek pajak berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">NOP</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nop', '... (Nomor Objek Pajak (NOP))')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Letak Objek Pajak</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'letak_objek', '... (Letak Objek Pajak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Tahun Pajak</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'tahun_pajak', '... (Tahun Pajak)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">PBB Terutang</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pbb_terutang', 'Rp ... (PBB Terutang)', prefix: 'Rp ')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adapun alasan saya mengajukan permohonan pengurangan adalah ${fillVar(vars, 'alasan_pengurangan', '... (Alasan Pengurangan)')}, sehingga saya merasa keberatan untuk melunasi PBB terutang sebagaimana tercantum dalam SPPT.
    </p>
    <p style="text-align: justify; ">
      Sebagai bahan pertimbangan, bersama surat ini saya lampirkan:
    </p>
    <ul>
      <li style="text-align: justify; ">Fotokopi SPPT PBB tahun pajak yang dimohonkan;</li>
      <li style="text-align: justify; ">Fotokopi Kartu Tanda Penduduk (KTP);</li>
      <li style="text-align: justify; ">Fotokopi bukti pelunasan PBB tahun sebelumnya;</li>
      <li style="text-align: justify; ">Dokumen pendukung alasan pengurangan, seperti surat keterangan penghasilan atau surat keterangan tidak mampu.</li>
    </ul>
    <p style="text-align: justify; ">
      Besar harapan saya agar permohonan ini dapat dipertimbangkan dan dikabulkan. Atas perhatian Bapak/Ibu, saya ucapkan terima kasih.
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
