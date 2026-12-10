// The app started on data left by older versions: a v1 or v2
// `surat_generator.db` (see test/support/legacy_db.dart) and v1.6.0+
// SharedPreferences. The schema migration itself is unit-tested in
// test/legacy_data_test.dart; this checks the screens on top of it.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:terator/persentations/account/screens/account_update_screen.dart';
import 'package:terator/persentations/home/screens/home_screen.dart';
import 'package:terator/persentations/bookmarks/screens/letter_bookmark_list_screen.dart';
import 'package:terator/persentations/kop_surat/screens/kop_surat_screen.dart';
import 'package:terator/persentations/letters/screens/letter_detail_screen.dart';
import 'package:terator/persentations/my_files/screens/letter_preview_screen.dart';
import 'package:terator/persentations/onboarding/screens/onboarding_screen.dart';

import '../test/support/legacy_db.dart';
import 'support/test_app.dart';

Future<void> _startOnLegacyData(WidgetTester tester,
    {required int version, bool premium = false}) async {
  await resetState(prefs: legacyKopPrefs, premium: premium);
  await tester.runAsync(() =>
      createLegacyDatabase('$documentsPath/$dbFileName', version: version));
  final done = await tester.runAsync(OnboardingScreen.isDone);
  await pumpApp(tester, showOnboarding: !done!);
}

Future<void> _options(WidgetTester tester, String title) async {
  final row = find.ancestor(of: find.text(title), matching: find.byType(Row));
  await tapOn(tester,
      find.descendant(of: row.first, matching: find.byTooltip('Opsi surat')));
}

void main() {
  initHarness();

  testWidgets('old onboarding flag: straight to Beranda with old bookmarks',
      (tester) async {
    await _startOnLegacyData(tester, version: 2);
    expect(find.byType(OnboardingScreen), findsNothing);
    await scrollToFind(tester, find.text('Lihat semua'), screen: HomeScreen);

    await tapOn(tester, find.text('Lihat semua'));
    expect(find.byType(LetterBookmarkListScreen), findsOneWidget);
    for (final b in legacyBookmarks) {
      await pumpUntilFound(tester, find.text(b['title'] as String));
    }

    // An old bookmark still opens its template.
    await tapOn(tester, find.text('Surat Lamaran Pekerjaan'));
    expect(
        tester
            .widget<LetterDetailScreen>(find.byType(LetterDetailScreen))
            .keyLetter,
        'surat_lamaran_pekerjaan');
    expect(find.byTooltip('Hapus dari bookmark'), findsOneWidget);
  });

  testWidgets('File Saya: old letters list, preview, rename and delete',
      (tester) async {
    await _startOnLegacyData(tester, version: 1);
    await openTab(tester, 'File Saya');
    for (final l in legacyLetters) {
      await pumpUntilFound(tester, find.text(l['title'] as String));
    }
    expect(find.text('15 Jan 2023'), findsOneWidget);

    await _options(tester, 'Lamaran PT Sinar Digital');
    await tapOn(tester, find.text('Lihat surat'));
    expect(find.byType(LetterPreviewScreen), findsOneWidget);
    await pumpUntilFound(tester, find.text('Pratinjau gagal dibuat'));
    final html = (callsTo('convertHtmlToPdf').single.arguments as Map)['html'];
    expect(html, contains(legacyLetters.first['html']));
    await tapOn(tester, find.byTooltip('Kembali'));

    await _options(tester, 'Domisili untuk bank');
    await tapOn(tester, find.text('Ubah nama'));
    await tester.enterText(fieldLabeled('Nama file'), 'Domisili 2023');
    await tapOn(tester, find.text('Simpan nama'));
    await pumpUntilFound(tester, find.text('Domisili 2023'));

    await _options(tester, 'Izin sakit 8 Desember');
    await tapOn(tester, find.text('Hapus surat'));
    await tapOn(tester, find.text('Hapus'));
    await pumpUntilGone(tester, find.text('Izin sakit 8 Desember'));

    final rows = await queryTable(tester, 'letters');
    expect(rows.map((r) => r['title']),
        unorderedEquals(['Lamaran PT Sinar Digital', 'Domisili 2023']));
  });

  testWidgets('Akun Surat: old accounts list and can be edited',
      (tester) async {
    await _startOnLegacyData(tester, version: 1);
    await openTab(tester, 'Akun Surat');
    await pumpUntilFound(tester, find.text('Siti Rahmawati'));
    expect(find.text('Budi Santoso'), findsOneWidget);
    // No `position` before v3: the caption falls back to school and city.
    expect(find.text('Universitas Airlangga · Sidoarjo'), findsOneWidget);
    expect(find.text('Malang'), findsOneWidget);

    await tapOn(tester, find.text('Budi Santoso'));
    expect(find.byType(AccountUpdateScreen), findsOneWidget);
    await tester.enterText(fieldLabeled('Jabatan'), 'Ketua RT 04');
    await tapOn(tester, find.text('Simpan perubahan'));
    await pumpUntilFound(tester, find.text('Ketua RT 04 · Malang'));

    final rows = await queryTable(tester, 'accounts');
    final budi = rows.firstWhere((r) => r['name'] == 'Budi Santoso');
    expect(budi['position'], 'Ketua RT 04');
    expect(budi['telephone'], '0857-1122-3344');
    final siti = rows.firstWhere((r) => r['name'] == 'Siti Rahmawati');
    expect(siti['signature_image'], legacySignatureBase64);
  });

  testWidgets('v1 database: bookmarking works after the upgrade',
      (tester) async {
    await _startOnLegacyData(tester, version: 1);
    await scrollBerandaToEnd(tester);
    expect(find.text('Surat tersimpan'), findsNothing);
    await scrollToFind(tester, find.text('Surat Pengunduran Diri'),
        screen: HomeScreen, up: true);
    await tapOn(tester, find.text('Surat Pengunduran Diri'));
    await tapOn(tester, find.byTooltip('Simpan ke bookmark'));
    await pumpUntilFound(tester, find.byTooltip('Hapus dari bookmark'));
    expect((await queryTable(tester, 'bookmarks')).single['letter_key'],
        'surat_pengunduran_diri');
  });

  testWidgets('old kop config: loaded in the form and used on its letters',
      (tester) async {
    await _startOnLegacyData(tester, version: 2, premium: true);

    // The kop switch saved for this template by the old version is still on.
    // On the "Sering dipakai" strip (also listed lower down as a bookmark).
    await tapOn(tester, find.text('Surat Izin Tidak Masuk Sekolah').first);
    await pumpUntilFound(tester, find.text('Pratinjau gagal dimuat'));
    expect(tester.widget<Switch>(find.byType(Switch)).value, isTrue);
    final html =
        (callsTo('convertHtmlToPdf').last.arguments as Map)['html'] as String;
    expect(html, contains('SMA Negeri 1 Sidoarjo'));
    await tapOn(tester, find.byTooltip('Kembali'));

    await openTab(tester, 'Pengaturan');
    await tapOn(tester, find.text('Kop surat'));
    await pumpUntilFound(tester, find.text('Simpan kop surat'));
    expect(
        tester
            .widget<TextField>(fieldLabeled('Nama instansi'))
            .controller!
            .text,
        'SMA Negeri 1 Sidoarjo');
    expect(find.text('Terakreditasi A'), findsWidgets);
    await scrollToFind(tester, find.text('Pendidikan'), screen: KopSuratScreen);
  });
}
