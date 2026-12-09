import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratPermohonanRekomendasiVariables = [
  LetterVariable(
      key: 'nama_pemberi_rekomendasi',
      label: 'Nama Pemberi Rekomendasi',
      hint: 'mis. Dr. Budi Santoso, M.Si.'),
  LetterVariable(
      key: 'jabatan_pemberi_rekomendasi',
      label: 'Jabatan/Instansi Pemberi Rekomendasi'),
  LetterVariable(
      key: 'hubungan',
      label: 'Hubungan dengan Pemberi Rekomendasi',
      hint: 'mis. mahasiswa bimbingan / mantan staf'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan Rekomendasi',
      type: LetterVariableType.multiline,
      hint: 'mis. pendaftaran beasiswa LPDP'),
  LetterVariable(
      key: 'lembaga_tujuan',
      label: 'Lembaga Tujuan',
      hint: 'mis. Universitas Gadjah Mada'),
  LetterVariable(
      key: 'batas_waktu',
      label: 'Batas Waktu Pengumpulan',
      type: LetterVariableType.date),
];

String suratPermohonanRekomendasi(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: right; ">${account?.letterCityWritten ?? ''}, $dateNow2</p>
    <p><br></p>
    <p>
      Perihal : <b>Permohonan Surat Rekomendasi</b>
    </p>
    <p><br></p>
    <p>
      Kepada Yth.
      <br>
      ${fillVar(vars, 'nama_pemberi_rekomendasi', '... (Nama Pemberi Rekomendasi)')}
      <br>
      ${fillVar(vars, 'jabatan_pemberi_rekomendasi', '... (Jabatan/Instansi Pemberi Rekomendasi)')}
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
            <td style="white-space: nowrap">Tempat/Tgl. Lahir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.placeAndDateOfBirth ?? ''}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Pendidikan Terakhir</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.lastEducation ?? ''}</td>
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
      Saya adalah ${fillVar(vars, 'hubungan', '... (Hubungan dengan Pemberi Rekomendasi)')} Bapak/Ibu. Melalui surat ini, saya bermaksud memohon kesediaan Bapak/Ibu untuk memberikan surat rekomendasi sebagai salah satu persyaratan ${fillVar(vars, 'keperluan', '... (Keperluan Rekomendasi)')} di ${fillVar(vars, 'lembaga_tujuan', '... (Lembaga Tujuan)')}.
    </p>
    <p style="text-align: justify; ">
      Surat rekomendasi tersebut perlu saya serahkan paling lambat tanggal ${fillVar(vars, 'batas_waktu', '... (Batas Waktu Pengumpulan)')}. Untuk memudahkan Bapak/Ibu, saya bersedia melengkapi data pendukung seperti daftar riwayat hidup, transkrip, atau dokumen lain yang diperlukan.
    </p>
    <p style="text-align: justify; ">
      Demikian surat permohonan ini saya sampaikan. Atas perhatian, waktu, dan kesediaan Bapak/Ibu, saya ucapkan terima kasih.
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
