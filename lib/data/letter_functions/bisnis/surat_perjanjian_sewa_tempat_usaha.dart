import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPerjanjianSewaTempatUsahaVariables = [
  LetterVariable(key: 'nama_penyewa', label: 'Nama Penyewa'),
  LetterVariable(key: 'nik_penyewa', label: 'NIK Penyewa'),
  LetterVariable(
      key: 'alamat_penyewa',
      label: 'Alamat Penyewa',
      type: LetterVariableType.multiline),
  LetterVariable(key: 'telepon_penyewa', label: 'No. Telepon Penyewa'),
  LetterVariable(
      key: 'jenis_tempat',
      label: 'Jenis Tempat Usaha',
      hint: 'mis. ruko 2 lantai / kios / lapak'),
  LetterVariable(
      key: 'alamat_tempat_usaha',
      label: 'Alamat Tempat Usaha',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'luas_tempat', label: 'Luas Tempat', hint: 'mis. 4 x 6 meter'),
  LetterVariable(
      key: 'peruntukan',
      label: 'Peruntukan Usaha',
      hint: 'mis. usaha warung makan'),
  LetterVariable(
      key: 'lama_sewa', label: 'Lama Sewa', hint: 'mis. 1 (satu) tahun'),
  LetterVariable(
      key: 'tanggal_mulai',
      label: 'Tanggal Mulai Sewa',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'tanggal_berakhir',
      label: 'Tanggal Berakhir Sewa',
      type: LetterVariableType.date),
  LetterVariable(
      key: 'nominal_sewa',
      label: 'Harga Sewa',
      type: LetterVariableType.currency),
  LetterVariable(
      key: 'cara_pembayaran',
      label: 'Cara Pembayaran',
      type: LetterVariableType.choice,
      options: [
        'Dibayar lunas di muka',
        'Dibayar setiap bulan',
        'Dibayar setiap tahun',
      ]),
  LetterVariable(
      key: 'uang_jaminan',
      label: 'Uang Jaminan',
      type: LetterVariableType.currency),
];

String suratPerjanjianSewaTempatUsaha(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT PERJANJIAN SEWA TEMPAT USAHA</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Pada hari ini, $dateNow2, yang bertanda tangan di bawah ini:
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
            <td style="white-space: nowrap">No. Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.telephone ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut <b>PIHAK PERTAMA</b> (Pemilik), dan:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Nama</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nama_penyewa', '... (Nama Penyewa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">NIK</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'nik_penyewa', '... (NIK Penyewa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'alamat_penyewa', '... (Alamat Penyewa)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">No. Telepon</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'telepon_penyewa', '... (No. Telepon Penyewa)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Selanjutnya disebut <b>PIHAK KEDUA</b> (Penyewa). Kedua belah pihak sepakat untuk mengadakan perjanjian sewa tempat usaha dengan ketentuan sebagai berikut:
    </p>
    <p style="text-align: justify; "><b>Pasal 1 - Objek Sewa</b></p>
    <p style="text-align: justify; ">
      PIHAK PERTAMA menyewakan kepada PIHAK KEDUA sebuah ${fillVar(vars, 'jenis_tempat', '... (Jenis Tempat Usaha)')} dengan luas ${fillVar(vars, 'luas_tempat', '... (Luas Tempat)')} yang terletak di ${fillVar(vars, 'alamat_tempat_usaha', '... (Alamat Tempat Usaha)')}, yang akan digunakan oleh PIHAK KEDUA untuk ${fillVar(vars, 'peruntukan', '... (Peruntukan Usaha)')}.
    </p>
    <p style="text-align: justify; "><b>Pasal 2 - Jangka Waktu Sewa</b></p>
    <p style="text-align: justify; ">
      Sewa berlangsung selama ${fillVar(vars, 'lama_sewa', '... (Lama Sewa)')}, terhitung sejak tanggal ${fillVar(vars, 'tanggal_mulai', '... (Tanggal Mulai Sewa)')} sampai dengan tanggal ${fillVar(vars, 'tanggal_berakhir', '... (Tanggal Berakhir Sewa)')}.
    </p>
    <p style="text-align: justify; "><b>Pasal 3 - Harga Sewa dan Pembayaran</b></p>
    <p style="text-align: justify; ">
      Harga sewa yang disepakati adalah sebesar ${fillVar(vars, 'nominal_sewa', 'Rp ... (Harga Sewa)', prefix: 'Rp ')} yang ${fillVar(vars, 'cara_pembayaran', '... (Cara Pembayaran)')}. Selain itu, PIHAK KEDUA menyerahkan uang jaminan sebesar ${fillVar(vars, 'uang_jaminan', 'Rp ... (Uang Jaminan)', prefix: 'Rp ')} yang akan dikembalikan pada akhir masa sewa setelah dikurangi biaya kerusakan (apabila ada).
    </p>
    <p style="text-align: justify; "><b>Pasal 4 - Kewajiban Pihak Kedua</b></p>
    <ul>
      <li>Menggunakan tempat usaha hanya sesuai peruntukan yang disepakati;</li>
      <li>Membayar biaya listrik, air, kebersihan, dan keamanan selama masa sewa;</li>
      <li>Menjaga dan merawat tempat usaha serta tidak mengubah bentuk bangunan tanpa izin tertulis PIHAK PERTAMA;</li>
      <li>Tidak menyewakan kembali tempat usaha kepada pihak lain tanpa persetujuan PIHAK PERTAMA;</li>
      <li>Mengurus sendiri perizinan usaha yang diperlukan.</li>
    </ul>
    <p style="text-align: justify; "><b>Pasal 5 - Kewajiban Pihak Pertama</b></p>
    <p style="text-align: justify; ">
      PIHAK PERTAMA menjamin bahwa tempat usaha tersebut adalah miliknya yang sah, tidak dalam sengketa, serta menyerahkan tempat usaha dalam keadaan baik dan siap digunakan. Kerusakan struktur bangunan yang bukan disebabkan oleh PIHAK KEDUA menjadi tanggung jawab PIHAK PERTAMA.
    </p>
    <p style="text-align: justify; "><b>Pasal 6 - Berakhirnya Perjanjian</b></p>
    <p style="text-align: justify; ">
      Apabila PIHAK KEDUA hendak memperpanjang masa sewa, wajib memberitahukan kepada PIHAK PERTAMA paling lambat 1 (satu) bulan sebelum masa sewa berakhir. Pada akhir masa sewa, PIHAK KEDUA wajib mengosongkan dan menyerahkan kembali tempat usaha dalam keadaan baik.
    </p>
    <p style="text-align: justify; "><b>Pasal 7 - Penyelesaian Perselisihan</b></p>
    <p style="text-align: justify; ">
      Segala perselisihan yang timbul akan diselesaikan secara musyawarah untuk mufakat. Apabila tidak tercapai kesepakatan, kedua belah pihak sepakat menyelesaikannya melalui jalur hukum yang berlaku.
    </p>
    <p style="text-align: justify; ">
      Demikian surat perjanjian ini dibuat dalam rangkap dua, masing-masing bermeterai cukup dan memiliki kekuatan hukum yang sama, serta ditandatangani oleh kedua belah pihak dalam keadaan sadar tanpa paksaan dari pihak mana pun.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <br>
            <span style="white-space: nowrap">Pihak Kedua,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">Pihak Pertama,</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            ${img == null ? '<br><br><br><br><br>' : ''}
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? ''}
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <p>
              <span style="white-space: nowrap">${fillVar(vars, 'nama_penyewa', '... (Nama Penyewa)')}</span>
            </p>
          </td>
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
