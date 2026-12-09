import 'package:intl/intl.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/models/letter_variable.dart';

const List<LetterVariable> suratKeteranganPetaniVariables = [
  LetterVariable(
      key: 'jabatan_pejabat',
      label: 'Jabatan Pejabat',
      hint: 'mis. Kepala Desa Tanjungsari'),
  LetterVariable(key: 'nama_pejabat', label: 'Nama Pejabat'),
  LetterVariable(key: 'nik', label: 'NIK'),
  LetterVariable(
      key: 'jenis_komoditas',
      label: 'Jenis Komoditas',
      hint: 'mis. padi dan jagung'),
  LetterVariable(
      key: 'luas_lahan', label: 'Luas Lahan', hint: 'mis. 0,5 hektare'),
  LetterVariable(
      key: 'lokasi_lahan',
      label: 'Lokasi Lahan',
      type: LetterVariableType.multiline),
  LetterVariable(
      key: 'status_lahan',
      label: 'Status Lahan',
      type: LetterVariableType.choice,
      options: ['Milik Sendiri', 'Sewa', 'Garapan/Bagi Hasil']),
  LetterVariable(
      key: 'lama_bertani', label: 'Lama Bertani', hint: 'mis. 10 tahun'),
  LetterVariable(
      key: 'keperluan',
      label: 'Keperluan',
      hint: 'mis. pengajuan Kredit Usaha Rakyat (KUR) / Kartu Tani'),
];

String suratKeteranganPetani(
    LetterModel? letter, String? img, AccountModel? account,
    [Map<String, String>? vars]) {
  String dateNow2 = DateFormat("d MMMM yyyy", "id_ID").format(DateTime.now());

  String html = """
    <p style="text-align: center;">
      <b>SURAT KETERANGAN PETANI</b>
    </p>
    <p><br></p>
    <p style="text-align: justify; ">
      Yang bertanda tangan di bawah ini ${fillVar(vars, 'jabatan_pejabat', '... (Jabatan Pejabat)')}, menerangkan dengan sebenarnya bahwa:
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
            <td style="white-space: nowrap">Alamat</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${account?.address ?? ''}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Adalah benar warga kami yang bermata pencaharian sebagai <b>petani</b> selama kurang lebih ${fillVar(vars, 'lama_bertani', '... (Lama Bertani)')}, dengan keterangan usaha tani sebagai berikut:
    </p>
    <p>
      <table border="0" style="width:100%">
        <tbody>
          <tr>
            <td style="white-space: nowrap">Jenis Komoditas</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'jenis_komoditas', '... (Jenis Komoditas)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Luas Lahan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'luas_lahan', '... (Luas Lahan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Lokasi Lahan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'lokasi_lahan', '... (Lokasi Lahan)')}</td>
          </tr>
          <tr>
            <td style="white-space: nowrap">Status Lahan</td>
            <td>:&nbsp</td>
            <td style="width: 100%">${fillVar(vars, 'status_lahan', '... (Status Lahan)')}</td>
          </tr>
        </tbody>
      </table>
    </p>
    <p style="text-align: justify; ">
      Surat keterangan ini diberikan kepada yang bersangkutan untuk keperluan ${fillVar(vars, 'keperluan', '... (Keperluan)')}.
    </p>
    <p style="text-align: justify; ">
      Demikian surat keterangan ini dibuat dengan sebenarnya untuk dapat dipergunakan sebagaimana mestinya.
    </p>
    <p><br></p>
    <table>
      <tbody>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            <br>
            <span style="white-space: nowrap">Yang Bersangkutan,</span>
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            <span style="white-space: nowrap">${account?.letterCityWritten ?? ''}, $dateNow2</span>
            <br>
            <span style="white-space: nowrap">${fillVar(vars, 'jabatan_pejabat', '... (Jabatan Pejabat)')},</span>
          </td>
        </tr>
        <tr>
          <td style="vertical-align:top;text-align:center;">
            ${img ?? '<br><br><br><br><br>'}
          </td>
          <td style="width: 100%">&nbsp;</td>
          <td style="vertical-align:top;text-align:center;">
            &nbsp;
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
              <span style="white-space: nowrap">${fillVar(vars, 'nama_pejabat', '... (Nama Pejabat)')}</span>
            </p>
          </td>
        </tr>
      </tbody>
    </table>
    <br><br><br>
  """;

  return html;
}
