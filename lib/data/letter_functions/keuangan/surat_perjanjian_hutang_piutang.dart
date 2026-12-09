import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPerjanjianHutangPiutangVariables = [
  LetterVariable(
      key: 'hari_tanggal_perjanjian',
      label: 'Hari/Tanggal Perjanjian',
      type: LetterVariableType.dateWithDay),
  LetterVariable(
      key: 'nik_pihak_pertama',
      label: 'NIK Pihak Pertama',
      type: LetterVariableType.number),
  LetterVariable(
      key: 'pekerjaan_pihak_pertama', label: 'Pekerjaan Pihak Pertama'),
  LetterVariable(
      key: 'nama_pihak_kedua',
      label: 'Nama Pihak Kedua',
      hint: 'Pemberi pinjaman'),
  LetterVariable(
      key: 'nik_pihak_kedua',
      label: 'NIK Pihak Kedua',
      type: LetterVariableType.number),
  LetterVariable(key: 'pekerjaan_pihak_kedua', label: 'Pekerjaan Pihak Kedua'),
  LetterVariable(
      key: 'alamat_pihak_kedua',
      label: 'Alamat Pihak Kedua',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'nominal_pinjaman',
      label: 'Nominal Pinjaman',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'terbilang', label: 'Terbilang', hint: 'mis. Sepuluh juta rupiah'),
  LetterVariable(
      key: 'cara_pembayaran',
      label: 'Cara Pengembalian',
      type: LetterVariableType.choice,
      options: ['dibayar lunas sekaligus', 'dicicil setiap bulan']),
  LetterVariable(
      key: 'besar_cicilan',
      label: 'Besar Cicilan per Bulan',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'tanggal_jatuh_tempo',
      label: 'Tanggal Jatuh Tempo',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'jaminan',
      label: 'Jaminan',
      type: LetterVariableType.multiline,
      hint: 'mis. BPKB sepeda motor No. ... / Tanpa jaminan'),
];

String suratPerjanjianHutangPiutang(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERJANJIAN HUTANG PIUTANG</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Pada hari ini ${fillVar(vars, 'hari_tanggal_perjanjian', '... (Hari/Tanggal Perjanjian)')}, kami yang bertanda tangan di bawah ini:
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
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_pihak_pertama', '... (NIK Pihak Pertama)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan_pihak_pertama', '... (Pekerjaan Pihak Pertama)')}</td>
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
      Selanjutnya disebut sebagai <b>PIHAK PERTAMA</b> (Peminjam).
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_pihak_kedua', '... (Nama Pihak Kedua)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_pihak_kedua', '... (NIK Pihak Kedua)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pekerjaan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'pekerjaan_pihak_kedua', '... (Pekerjaan Pihak Kedua)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_pihak_kedua', '... (Alamat Pihak Kedua)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut sebagai <b>PIHAK KEDUA</b> (Pemberi Pinjaman).
    </p>
    <p style="text-align: justify; ">
      Kedua belah pihak sepakat untuk mengadakan perjanjian hutang piutang dengan ketentuan sebagai berikut:
    </p>
    <p style="text-align: center;"><b>Pasal 1<br>Jumlah Pinjaman</b></p>
    <p style="text-align: justify; ">
      PIHAK KEDUA memberikan pinjaman uang kepada PIHAK PERTAMA sebesar ${fillVar(vars, 'nominal_pinjaman', 'Rp ... (Nominal Pinjaman)', prefix: 'Rp ')} (${fillVar(vars, 'terbilang', '... (Terbilang)')}), dan PIHAK PERTAMA mengakui telah menerima uang tersebut secara penuh pada saat perjanjian ini ditandatangani.
    </p>
    <p style="text-align: center;"><b>Pasal 2<br>Pengembalian Pinjaman</b></p>
    <p style="text-align: justify; ">
      PIHAK PERTAMA wajib mengembalikan pinjaman tersebut dengan cara ${fillVar(vars, 'cara_pembayaran', '... (Cara Pengembalian)')}, dengan besar cicilan ${fillVar(vars, 'besar_cicilan', 'Rp ... (Besar Cicilan per Bulan)', prefix: 'Rp ')} per bulan apabila dicicil, dan seluruh pinjaman harus sudah lunas selambat-lambatnya pada tanggal ${fillVar(vars, 'tanggal_jatuh_tempo', '... (Tanggal Jatuh Tempo)')}.
    </p>
    <p style="text-align: center;"><b>Pasal 3<br>Jaminan</b></p>
    <p style="text-align: justify; ">
      Sebagai jaminan atas pinjaman ini, PIHAK PERTAMA menyerahkan kepada PIHAK KEDUA: ${fillVar(vars, 'jaminan', '... (Jaminan)')}. Jaminan tersebut akan dikembalikan kepada PIHAK PERTAMA setelah seluruh pinjaman dilunasi.
    </p>
    <p style="text-align: center;"><b>Pasal 4<br>Wanprestasi</b></p>
    <p style="text-align: justify; ">
      Apabila PIHAK PERTAMA tidak dapat melunasi pinjaman sampai dengan tanggal jatuh tempo, kedua belah pihak akan menyelesaikannya secara musyawarah untuk mufakat. Apabila musyawarah tidak mencapai kesepakatan, kedua belah pihak sepakat menyelesaikannya melalui jalur hukum yang berlaku di Republik Indonesia.
    </p>
    <p style="text-align: center;"><b>Pasal 5<br>Penutup</b></p>
    <p style="text-align: justify; ">
      Surat perjanjian ini dibuat rangkap dua, masing-masing bermeterai cukup dan mempunyai kekuatan hukum yang sama, serta ditandatangani oleh kedua belah pihak dalam keadaan sadar dan tanpa paksaan dari pihak manapun.
    </p>
    <p><br></p>
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">PIHAK PERTAMA,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">PIHAK KEDUA,</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? '<br><br><br><br><br>'}
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            ${img == null ? '<br><br><br><br><br>' : ''}
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${account?.name ?? ''}</span>
            </p>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${fillVar(vars, 'nama_pihak_kedua', '... (Nama Pihak Kedua)')}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
