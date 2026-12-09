// Data written by earlier app versions must keep working after an update.
// Builds `surat_generator.db` with the exact schema of older releases
// (v1: accounts without `position` + letters, as `_onCreate` in e49e5da;
// v2: + bookmarks, as in 4fa15d2 / v1.6.0), then opens it through the
// current repositories, which run `_onUpgrade`.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:path_provider_platform_interface/path_provider_platform_interface.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:terator/data/kop_surat_designs.dart';
import 'package:terator/data/letter_data.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/persentations/onboarding/screens/onboarding_screen.dart';
import 'package:terator/repositories/account_repository.dart';
import 'package:terator/repositories/bookmark_repository.dart';
import 'package:terator/repositories/kop_surat_repository.dart';
import 'package:terator/repositories/letter_repository.dart';

import 'support/legacy_db.dart';
import 'support/released_letter_keys.dart';

class _DirPathProvider extends PathProviderPlatform {
  _DirPathProvider(this.path);
  final String path;
  @override
  Future<String?> getApplicationDocumentsPath() async => path;
  @override
  Future<String?> getTemporaryPath() async => path;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late Directory dir;
  late String dbPath;

  setUpAll(() async {
    await initializeDateFormatting('id_ID', null);
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
    dir = await Directory.systemTemp.createTemp('terator_legacy_');
    dbPath = '${dir.path}/surat_generator.db';
    PathProviderPlatform.instance = _DirPathProvider(dir.path);
  });

  setUp(() async {
    await databaseFactory.deleteDatabase(dbPath);
    SharedPreferences.setMockInitialValues({});
  });

  tearDownAll(() => dir.delete(recursive: true));

  Future<int> userVersion() async {
    final db = await databaseFactory.openDatabase(dbPath);
    final rows = await db.rawQuery('PRAGMA user_version');
    return rows.first.values.first as int;
  }

  Future<List<String>> accountColumns() async {
    final db = await databaseFactory.openDatabase(dbPath);
    final rows = await db.rawQuery('PRAGMA table_info(accounts)');
    return rows.map((r) => r['name'] as String).toList();
  }

  test('legacy fixtures really have the old schema', () async {
    await createLegacyDatabase(dbPath, version: 1);
    expect(await userVersion(), 1);
    expect(await accountColumns(), isNot(contains('position')));
    final db = await databaseFactory.openDatabase(dbPath);
    final tables = await db
        .rawQuery("SELECT name FROM sqlite_master WHERE type = 'table'");
    expect(tables.map((t) => t['name']), isNot(contains('bookmarks')));
    await db.close();
  });

  group('v1 database (accounts + letters, no position, no bookmarks)', () {
    setUp(() => createLegacyDatabase(dbPath, version: 1));

    test('upgrades to the current schema on first open', () async {
      final accounts = await AccountRepository().all();
      expect(accounts, hasLength(legacyAccounts.length));
      expect(await userVersion(), 3);
      expect(await accountColumns(), contains('position'));
      // The bookmarks table now exists and is empty.
      expect(await BookmarkRepository().all(), isEmpty);
    });

    test('old accounts read back field by field', () async {
      final accounts = await AccountRepository().all();
      final siti = accounts.firstWhere((a) => a.name == 'Siti Rahmawati');
      final old = legacyAccounts.first;
      expect(siti.placeAndDateOfBirth, old['place_and_date_of_birth']);
      expect(siti.gender, old['gender']);
      expect(siti.telephone, old['telephone']);
      expect(siti.email, old['email']);
      expect(siti.address, old['address']);
      expect(siti.letterCityWritten, old['letter_city_written']);
      expect(siti.educationInstitution, old['education_institution']);
      expect(siti.signatureImage, legacySignatureBase64);
      expect(base64Decode(siti.signatureImage!), isNotEmpty);
      expect(siti.position, isNull);

      // A sparse old row: unset columns come back as null, not "null".
      final budi = accounts.firstWhere((a) => a.name == 'Budi Santoso');
      expect(budi.email, isNull);
      expect(budi.signatureImage, isNull);
      expect(budi.parentName, isNull);
    });

    test('AccountModel / LetterModel.fromJson accept upgraded rows', () async {
      final db = await databaseFactory.openDatabase(dbPath);
      await AccountRepository().count(); // runs the upgrade
      final accountRow = (await db.query('accounts')).first;
      final account = AccountModel.fromJson(accountRow);
      expect(account.name, 'Siti Rahmawati');
      expect(account.position, isNull);
      expect(account.signatureImage, legacySignatureBase64);

      final letterRow = (await db.query('letters', orderBy: 'id')).first;
      final letter = LetterModel.fromJson(letterRow);
      expect(letter.title, legacyLetters.first['title']);
      expect(letter.html, legacyLetters.first['html']);
      expect(letter.withSignature, 1);
    });

    test('old letters read back, search and filter work', () async {
      final repo = LetterRepository();
      final letters = await repo.all();
      expect(letters.map((l) => l.title),
          unorderedEquals(legacyLetters.map((l) => l['title'])));
      final lamaran =
          letters.firstWhere((l) => l.title == 'Lamaran PT Sinar Digital');
      expect(lamaran.html, contains('Siti Rahmawati'));
      expect(lamaran.withSignature, 1);
      expect(lamaran.accountId, 1);

      expect((await repo.all(query: 'Domisili')).map((l) => l.title),
          ['Domisili untuk bank']);
      expect(
          (await repo.all(templateNames: ['Surat Izin Sakit']))
              .map((l) => l.title),
          ['Izin sakit 8 Desember']);
    });

    test('new writes work on the upgraded database', () async {
      final accounts = AccountRepository();
      await accounts.update({
        'id': 1,
        'name': 'Siti Rahmawati',
        'position': 'Kepala Bagian',
        'updated_at': '2026-12-09 10:00:00',
      });
      final newId = await accounts.insert({
        'name': 'Dewi Anggraini',
        'position': 'Siswa',
        'created_at': '2026-12-09 10:00:00',
        'updated_at': '2026-12-09 10:00:00',
      });
      expect(newId, greaterThan(legacyAccounts.length));
      final all = await accounts.all();
      expect(all.firstWhere((a) => a.id == 1).position, 'Kepala Bagian');
      // Updating position kept the signature.
      expect(all.firstWhere((a) => a.id == 1).signatureImage,
          legacySignatureBase64);
      expect(all.firstWhere((a) => a.id == newId).position, 'Siswa');
      expect(await accounts.count(), legacyAccounts.length + 1);

      final letters = LetterRepository();
      await letters.update({'id': 1, 'title': 'Lamaran (revisi)'});
      await letters.delete(2);
      final titles = (await letters.all()).map((l) => l.title).toList();
      expect(titles, contains('Lamaran (revisi)'));
      expect(titles, hasLength(legacyLetters.length - 1));

      final bookmarks = BookmarkRepository();
      await bookmarks.insert({
        'letter_key': 'surat_izin_sakit',
        'title': 'Surat Izin Sakit',
        'created_at': '2026-12-09 10:00:00',
      });
      expect((await bookmarks.findByKey('surat_izin_sakit'))?.title,
          'Surat Izin Sakit');
    });
  });

  group('v2 database (with bookmarks, no position)', () {
    setUp(() => createLegacyDatabase(dbPath, version: 2));

    test('old bookmarks survive the upgrade', () async {
      final bookmarks = await BookmarkRepository().all();
      expect(await userVersion(), 3);
      expect(bookmarks.map((b) => b.letterKey),
          unorderedEquals(legacyBookmarks.map((b) => b['letter_key'])));
      final lamaran =
          await BookmarkRepository().findByKey('surat_lamaran_pekerjaan');
      expect(lamaran?.title, 'Surat Lamaran Pekerjaan');
      expect(lamaran?.categoryTitle, 'Pekerjaan');
      // Every old bookmark still opens a template.
      for (final b in bookmarks) {
        expect(LetterData.html(b.letterKey!), isNotEmpty,
            reason: '${b.letterKey} no longer renders');
      }
    });

    test('accounts and letters still read after the v2 to v3 step', () async {
      expect(await AccountRepository().count(), legacyAccounts.length);
      expect(await LetterRepository().count(), legacyLetters.length);
      expect(await accountColumns(), contains('position'));
    });
  });

  group('SharedPreferences from older versions', () {
    test('onboarding_done keeps onboarding hidden', () async {
      SharedPreferences.setMockInitialValues({'onboarding_done': true});
      expect(await OnboardingScreen.isDone(), isTrue);
    });

    test('kop surat config from v1.6.0 reads back', () async {
      SharedPreferences.setMockInitialValues(legacyKopPrefs);
      final repo = KopSuratRepository();
      final kop = await repo.get();
      expect(kop.institutionName, 'SMA Negeri 1 Sidoarjo');
      expect(kop.subtitle, 'Terakreditasi A');
      expect(kop.address, 'Jl. Pendidikan No. 10, Sidoarjo');
      expect(kop.telephone, '(031) 1234567');
      expect(kop.email, 'info@sman1sidoarjo.sch.id');
      expect(kop.website, 'sman1sidoarjo.sch.id');
      expect(kop.designId, 'pendidikan');
      expect(kop.logoPath, isNull);
      expect(kop.isConfigured, isTrue);

      expect(await repo.enabledLetters(),
          {'surat_izin_tidak_masuk_sekolah', 'surat_permohonan_beasiswa'});
      final html = await repo.htmlForLetter('surat_izin_tidak_masuk_sekolah',
          isPremium: true);
      expect(html, contains('SMA Negeri 1 Sidoarjo'));
      expect(KopSuratRepository.hasKop(html), isTrue);
      expect(
          await repo.htmlForLetter('surat_izin_tidak_masuk_sekolah',
              isPremium: false),
          isEmpty);
    });

    test('kop config without design_id falls back to the default', () async {
      SharedPreferences.setMockInitialValues({
        'kop_surat_config': jsonEncode({'institution_name': 'PT Maju'}),
      });
      final kop = await KopSuratRepository().get();
      expect(kop.institutionName, 'PT Maju');
      expect(kop.designId, 'klasik');
    });

    test('every kop design id an older version saved still exists', () {
      for (final id in legacyKopDesignIds) {
        expect(KopSuratDesigns.byId(id).id, id, reason: id);
      }
    });

    test('kop letter keys saved by older versions still exist', () {
      final keys = (legacyKopPrefs['kop_surat_enabled_letters'] as List)
          .cast<String>();
      for (final key in keys) {
        expect(LetterData.html(key), isNotEmpty, reason: key);
      }
    });
  });

  test('released template keys still render', () {
    for (final key in releasedLetterKeys) {
      expect(LetterData.html(key), isNotEmpty, reason: key);
    }
  });
}
