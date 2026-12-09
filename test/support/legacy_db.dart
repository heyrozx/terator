// Fixtures for data written by older app versions. Used by
// test/legacy_data_test.dart and integration_test/legacy_data_test.dart.
//
// The SQL below is copied from `_onCreate` of those releases (column names
// resolved), not from the current lib/core/database.dart, so the current
// migration is tested against what is really on users' devices:
// - v1: e49e5da (and every release before 1.6.0)
// - v2: 4fa15d2 (v1.6.0), adds `bookmarks`
import 'dart:convert';

import 'package:sqflite_common_ffi/sqflite_ffi.dart';

const String _accountsV1 = '''
  CREATE TABLE accounts (
    id INTEGER PRIMARY KEY,
    parent_name TEXT NULL,
    name TEXT NULL,
    place_and_date_of_birth TEXT NULL,
    gender TEXT NULL,
    religion TEXT NULL,
    last_education TEXT NULL,
    education_number TEXT NULL,
    education_class TEXT NULL,
    education_institution TEXT NULL,
    education_faculty TEXT NULL,
    education_study_program TEXT NULL,
    education_address TEXT NULL,
    height_or_weight TEXT NULL,
    telephone TEXT NULL,
    email TEXT NULL,
    marital_status TEXT NULL,
    address TEXT NULL,
    signature_image TEXT NULL,
    letter_city_written TEXT NULL,
    created_at TEXT NULL,
    updated_at TEXT NULL
  )''';

const String _lettersV1 = '''
  CREATE TABLE letters (
    id INTEGER PRIMARY KEY,
    account_id INTEGER NULL,
    name TEXT NULL,
    title TEXT NULL,
    html TEXT NULL,
    with_signature INTEGER NULL,
    created_at TEXT NULL,
    updated_at TEXT NULL
  )''';

const String _bookmarksV2 = '''
  CREATE TABLE bookmarks (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    letter_key TEXT NOT NULL UNIQUE,
    title TEXT NULL,
    subtitle TEXT NULL,
    category_title TEXT NULL,
    created_at TEXT NULL
  )''';

/// A 1x1 transparent PNG, as the signature pad exported it.
const String legacySignatureBase64 =
    'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA60e6kgAAAABJRU5ErkJggg==';

const List<Map<String, Object?>> legacyAccounts = [
  {
    'id': 1,
    'parent_name': 'Ahmad Santoso',
    'name': 'Siti Rahmawati',
    'place_and_date_of_birth': 'Sidoarjo, 12 Mei 1998',
    'gender': 'Perempuan',
    'religion': 'Islam',
    'last_education': 'S1 Manajemen',
    'education_number': '20240001',
    'education_class': '',
    'education_institution': 'Universitas Airlangga',
    'education_faculty': 'Ekonomi',
    'education_study_program': 'Manajemen',
    'education_address': '',
    'height_or_weight': '',
    'telephone': '0812-3456-7890',
    'email': 'siti.rahma@gmail.com',
    'marital_status': 'Belum menikah',
    'address': 'Jl. Kenanga No. 5, Sidoarjo',
    'signature_image': legacySignatureBase64,
    'letter_city_written': 'Sidoarjo',
    'created_at': '2023-01-15 08:30:00',
    'updated_at': '2023-01-15 08:30:00',
  },
  // Saved by a very old version that only filled the required fields.
  {
    'id': 2,
    'name': 'Budi Santoso',
    'place_and_date_of_birth': 'Malang, 3 Februari 1985',
    'gender': 'Laki-laki',
    'telephone': '0857-1122-3344',
    'letter_city_written': 'Malang',
    'created_at': '2022-12-10 07:00:00',
    'updated_at': '2022-12-10 07:00:00',
  },
];

const List<Map<String, Object?>> legacyLetters = [
  {
    'id': 1,
    'account_id': 1,
    'name': 'Surat Lamaran Pekerjaan',
    'title': 'Lamaran PT Sinar Digital',
    'html': '<p style="text-align: right;">Sidoarjo, 15 Januari 2023</p>'
        '<p>Yth. HRD PT Sinar Digital</p><p>Saya yang bertanda tangan di '
        'bawah ini:</p><p>Nama: Siti Rahmawati</p>'
        "<img style='width:100%;' src='data:image/png;base64,"
        "$legacySignatureBase64'>",
    'with_signature': 1,
    'created_at': '2023-01-15 09:00:00',
    'updated_at': '2023-01-15 09:00:00',
  },
  {
    'id': 2,
    'account_id': 1,
    'name': 'Surat Izin Sakit',
    'title': 'Izin sakit 8 Desember',
    'html': '<p>Dengan hormat, saya Siti Rahmawati tidak dapat masuk kerja '
        'karena sakit.</p>',
    'with_signature': 0,
    'created_at': '2023-01-10 07:40:00',
    'updated_at': '2023-01-10 07:40:00',
  },
  {
    'id': 3,
    'account_id': 2,
    'name': 'Surat Keterangan Domisili',
    'title': 'Domisili untuk bank',
    'html': '<p>Yang bertanda tangan di bawah ini menerangkan bahwa Budi '
        'Santoso berdomisili di Malang.</p>',
    'with_signature': 0,
    'created_at': '2022-12-11 13:05:00',
    'updated_at': '2022-12-11 13:05:00',
  },
];

const List<Map<String, Object?>> legacyBookmarks = [
  {
    'letter_key': 'surat_lamaran_pekerjaan',
    'title': 'Surat Lamaran Pekerjaan',
    'subtitle': null,
    'category_title': 'Pekerjaan',
    'created_at': '2026-10-05 10:00:00',
  },
  {
    'letter_key': 'surat_izin_tidak_masuk_sekolah',
    'title': 'Surat Izin Tidak Masuk Sekolah',
    'subtitle': 'SMP/SMA',
    'category_title': 'Surat Sekolah',
    'created_at': '2026-10-04 10:00:00',
  },
];

/// SharedPreferences as v1.6.0+ left them: the kop config is
/// `jsonEncode(KopSuratModel.toJson())` of that release.
final Map<String, Object> legacyKopPrefs = {
  'onboarding_done': true,
  'kop_surat_config': jsonEncode({
    'logo_path': null,
    'secondary_logo_path': null,
    'institution_name': 'SMA Negeri 1 Sidoarjo',
    'subtitle': 'Terakreditasi A',
    'address': 'Jl. Pendidikan No. 10, Sidoarjo',
    'telephone': '(031) 1234567',
    'email': 'info@sman1sidoarjo.sch.id',
    'website': 'sman1sidoarjo.sch.id',
    'design_id': 'pendidikan',
  }),
  'kop_surat_enabled_letters': [
    'surat_izin_tidak_masuk_sekolah',
    'surat_permohonan_beasiswa',
  ],
};

/// Kop design ids offered by v1.6.0 up to v1.7.2; a saved `design_id` is one
/// of these.
const List<String> legacyKopDesignIds = [
  'klasik', 'pemerintahan', 'tengah', 'tengah_biru', 'pendidikan', //
  'bingkai', 'modern', 'elegan', 'dua_logo_kiri', 'rata_kanan',
  'minimalis', 'tanpa_logo',
];

/// Writes `surat_generator.db` at [path] as release [version] (1 or 2) left
/// it, rows included, and closes it. `PRAGMA user_version` is [version].
Future<void> createLegacyDatabase(String path, {required int version}) async {
  assert(version == 1 || version == 2);
  final db = await databaseFactory.openDatabase(path,
      options: OpenDatabaseOptions(
        version: version,
        onCreate: (db, _) async {
          await db.execute(_accountsV1);
          await db.execute(_lettersV1);
          if (version >= 2) await db.execute(_bookmarksV2);
        },
      ));
  for (final row in legacyAccounts) {
    await db.insert('accounts', row);
  }
  for (final row in legacyLetters) {
    await db.insert('letters', row);
  }
  if (version >= 2) {
    for (final row in legacyBookmarks) {
      await db.insert('bookmarks', row);
    }
  }
  await db.close();
}
