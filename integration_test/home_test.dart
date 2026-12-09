// Bottom navigation, Beranda (search, categories, "Sering dipakai",
// bookmarks) and the template detail screen.
//
// The detail screen's PDF preview is a native platform view (flutter_pdfview)
// fed by a WebView HTML-to-PDF converter; neither exists on flutter-tester.
// The converter is mocked to fail, so these tests check the HTML sent to it
// and the screen's error/retry state, not the rendered PDF.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:terator/persentations/bookmarks/screens/letter_bookmark_list_screen.dart';
import 'package:terator/persentations/home/screens/home_screen.dart';
import 'package:terator/persentations/kop_surat/screens/kop_surat_screen.dart';
import 'package:terator/persentations/letters/screens/letter_choose_account_screen.dart';
import 'package:terator/persentations/letters/screens/letter_detail_screen.dart';
import 'package:terator/persentations/letters/screens/letter_variable_form_screen.dart';

import 'support/test_app.dart';

const _popularTitles = {
  'Surat Izin Tidak Masuk Sekolah',
  'Surat Lamaran Pekerjaan',
  'Surat Pengunduran Diri',
  'Surat Keterangan Domisili',
};

/// A free template that is not on the "Sering dipakai" strip, so its title
/// appears once on Beranda.
String get _freeKey => allTemplates
    .firstWhere((l) =>
        !isPremiumTemplate(l['key']) && !_popularTitles.contains(l['title']))
    ['key'] as String;

String get _premiumKey =>
    allTemplates.firstWhere((l) => isPremiumTemplate(l['key']))['key']
        as String;

List<String> _previewHtmls() => callsTo('convertHtmlToPdf')
    .map((c) => (c.arguments as Map)['html'] as String)
    .toList();

Switch _kopSwitch(WidgetTester tester) => tester.widget<Switch>(find.byType(Switch));

void main() {
  initHarness();

  setUp(() => resetState(prefs: {'onboarding_done': true}));

  testWidgets('bottom navigation reaches every tab', (tester) async {
    final semantics = tester.ensureSemantics();
    await pumpApp(tester);

    for (final label in ['Beranda', 'File Saya', 'Akun Surat', 'Pengaturan']) {
      expect(find.byTooltip(label), findsOneWidget);
      expect(find.bySemanticsLabel(label), findsWidgets);
    }
    expect(find.text('Bikin surat apa hari ini?'), findsOneWidget);

    await openTab(tester, 'File Saya');
    expect(find.text('Surat yang sudah Anda simpan.'), findsOneWidget);
    expect(find.text('Bikin surat apa hari ini?'), findsNothing);

    await openTab(tester, 'Akun Surat');
    expect(find.text('Data diri yang otomatis mengisi setiap surat.'),
        findsOneWidget);

    await openTab(tester, 'Pengaturan');
    expect(find.text('Anda memakai versi gratis'), findsOneWidget);

    await openTab(tester, 'Beranda');
    expect(find.text('Bikin surat apa hari ini?'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('Beranda headline counts the registry templates',
      (tester) async {
    await pumpApp(tester);
    final count = allTemplates.map((l) => l['key']).toSet().length;
    expect(find.text('$count template surat resmi, tinggal isi data Anda.'),
        findsOneWidget);
    // Each category row shows its own count.
    for (final cat in categories) {
      expect(find.text('${(cat['letters'] as List).length} template'),
          findsWidgets);
    }
  });

  testWidgets('template search shows matches and opens the detail',
      (tester) async {
    await pumpApp(tester);
    final title = templateTitle(_freeKey);

    await tester.enterText(find.byType(TextField), title.toLowerCase());
    await pumpUntilFound(tester, find.text(title));
    await tapOn(tester, find.text(title));
    expect(find.byType(LetterDetailScreen), findsOneWidget);
    expect(
        tester.widget<LetterDetailScreen>(find.byType(LetterDetailScreen))
            .keyLetter,
        _freeKey);

    await tapOn(tester, find.byTooltip('Kembali'));
    await tester.enterText(find.byType(TextField), 'qwertyuiop');
    await pumpUntilFound(
        tester, find.textContaining('Template tidak ditemukan.'));
  });

  testWidgets('category list, in-category search, then a template',
      (tester) async {
    await pumpApp(tester);
    final first = categories.first;
    final letters = first['letters'] as List;
    final label = categoryLabelOf(letters.first['key']);

    await tapOn(tester, find.text(label));
    expect(find.text(first['title']), findsOneWidget);
    expect(find.text('${letters.length} template'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'tidak-ada-template-ini');
    await pumpUntilFound(tester, find.text('Template tidak ditemukan'));
    expect(find.text('0 template'), findsOneWidget);

    await tapOn(tester, find.byTooltip('Hapus pencarian'));
    expect(find.text('${letters.length} template'), findsOneWidget);

    final title = letters.last['title'] as String;
    await tapOn(tester, find.text(title));
    expect(find.byType(LetterDetailScreen), findsOneWidget);
    expect(find.text(title), findsOneWidget);
  });

  testWidgets('"Sering dipakai" opens a template; preview HTML and retry',
      (tester) async {
    await pumpApp(tester);
    await tapOn(tester, find.text('Surat Izin Tidak Masuk Sekolah'));
    expect(find.byType(LetterDetailScreen), findsOneWidget);

    await pumpUntilFound(tester, find.text('Pratinjau gagal dimuat'));
    final htmls = _previewHtmls();
    expect(htmls, hasLength(1));
    // The preview is filled with the sample account.
    expect(htmls.single, contains('Budi Santoso'));

    await tapOn(tester, find.text('Muat ulang'));
    await pumpUntilFound(tester, find.text('Pratinjau gagal dimuat'));
    expect(_previewHtmls(), hasLength(2));

    expect(find.text('Gunakan template ini'), findsOneWidget);
    expect(find.text('Template ini khusus pengguna Premium'), findsNothing);
  });

  testWidgets('bookmark a template, see it on Beranda and in the list',
      (tester) async {
    await pumpApp(tester);
    final title = templateTitle(_freeKey);
    await scrollBerandaToEnd(tester);
    expect(find.text('Surat tersimpan'), findsNothing);
    await scrollToFind(tester, find.text(categoryLabelOf(_freeKey)),
        screen: HomeScreen, up: true);

    await openTemplateFromBeranda(tester, _freeKey);
    await tapOn(tester, find.byTooltip('Simpan ke bookmark'));
    await pumpUntilFound(tester, find.byTooltip('Hapus dari bookmark'));
    expect(find.text('Template disimpan ke bookmark'), findsOneWidget);
    final rows = await queryTable(tester, 'bookmarks');
    expect(rows.single['letter_key'], _freeKey);
    expect(rows.single['title'], title);

    await tapOn(tester, find.byTooltip('Kembali'));
    await tapOn(tester, find.byTooltip('Kembali'));
    expect(find.text('Surat tersimpan'), findsOneWidget);
    expect(find.text(title), findsOneWidget);

    await tapOn(tester, find.text('Lihat semua'));
    expect(find.byType(LetterBookmarkListScreen), findsOneWidget);
    expect(find.text(title), findsOneWidget);

    // Opening it from the list and removing the bookmark empties the list.
    await tapOn(tester, find.text(title));
    await tapOn(tester, find.byTooltip('Hapus dari bookmark'));
    await pumpUntilFound(tester, find.byTooltip('Simpan ke bookmark'));
    expect(await queryTable(tester, 'bookmarks'), isEmpty);
    await tapOn(tester, find.byTooltip('Kembali'));
    await pumpUntilFound(tester, find.text('Belum ada surat tersimpan'));
    await tapOn(tester, find.byTooltip('Kembali'));
    await scrollBerandaToEnd(tester);
    expect(find.text('Surat tersimpan'), findsNothing);
  });

  testWidgets('kop switch is gated for free users', (tester) async {
    await pumpApp(tester);
    await openTemplateFromBeranda(tester, _freeKey);
    expect(_kopSwitch(tester).value, isFalse);

    await tapOn(tester, find.byType(Switch));
    expect(premiumGateSheet, findsOneWidget);
    await dismissSheet(tester);

    expect(_kopSwitch(tester).value, isFalse);
    expect(await prefValue(tester, 'kop_surat_enabled_letters'), isNull);
  });

  testWidgets('premium template: locked, then unlocked by a purchase',
      (tester) async {
    await pumpApp(tester);
    await openTemplateFromBeranda(tester, _premiumKey);
    expect(find.text('Template ini khusus pengguna Premium'), findsOneWidget);

    await tapOn(tester, find.text('Gunakan template ini'));
    expect(premiumGateSheet, findsOneWidget);
    expect(find.byType(LetterVariableFormScreen), findsNothing);
    expect(find.byType(LetterChooseAccountScreen), findsNothing);

    // Cancelled paywall: still locked.
    await tapOn(tester, find.text('Lihat paket Premium'));
    expect(callsTo('presentPaywallIfNeeded'), hasLength(1));
    expect(find.text('Template ini khusus pengguna Premium'), findsOneWidget);

    // Purchase in the paywall: unlocked without leaving the screen.
    FakeRevenueCat.paywallResult = 'PURCHASED';
    await tapOn(tester, find.text('Gunakan template ini'));
    await tapOn(tester, find.text('Lihat paket Premium'));
    await pumpUntilGone(
        tester, find.text('Template ini khusus pengguna Premium'));

    await tapOn(tester, find.text('Gunakan template ini'));
    expect(premiumGateSheet, findsNothing);
    expect(
        find.byType(LetterVariableFormScreen)
            .evaluate()
            .followedBy(find.byType(LetterChooseAccountScreen).evaluate()),
        isNotEmpty);
  });

  testWidgets('premium user: kop switch asks for a kop, then applies it',
      (tester) async {
    await resetState(prefs: {'onboarding_done': true}, premium: true);
    await pumpApp(tester);
    await openTemplateFromBeranda(tester, _premiumKey);
    expect(find.text('Template ini khusus pengguna Premium'), findsNothing);
    await pumpUntilFound(tester, find.text('Pratinjau gagal dimuat'));
    expect(_previewHtmls().last, isNot(contains('PT Maju Bersama')));

    await tapOn(tester, find.byType(Switch));
    expect(find.text('Atur kop surat dulu sebelum memakainya'),
        findsOneWidget);
    expect(find.byType(KopSuratScreen), findsOneWidget);
    await pumpUntilFound(tester, fieldLabeled('Nama instansi'));
    await tester.enterText(fieldLabeled('Nama instansi'), 'PT Maju Bersama');
    await tapOn(tester, find.text('Simpan kop surat'));

    expect(find.byType(KopSuratScreen), findsNothing);
    await pumpUntilFound(tester, find.text('Pratinjau gagal dimuat'));
    expect(_kopSwitch(tester).value, isTrue);
    expect(await prefValue(tester, 'kop_surat_enabled_letters'),
        [_premiumKey]);
    expect(_previewHtmls().last, contains('PT Maju Bersama'));

    // Off again: kop leaves the preview.
    await tapOn(tester, find.byType(Switch));
    await pumpUntilFound(tester, find.text('Pratinjau gagal dimuat'));
    expect(_kopSwitch(tester).value, isFalse);
    expect(_previewHtmls().last, isNot(contains('PT Maju Bersama')));
    expect(await prefValue(tester, 'kop_surat_enabled_letters'), isEmpty);
  });

  testWidgets('Premium chip in the app bar opens the premium sheet',
      (tester) async {
    await pumpApp(tester);
    await tapOn(tester, find.text('Premium'));
    expect(premiumGateSheet, findsOneWidget);
    await dismissSheet(tester);

    // Restore from the sheet without a purchase on the account.
    await tapOn(tester, find.text('Premium'));
    await tapOn(tester, find.text('Pulihkan pembelian'));
    expect(callsTo('restorePurchases'), hasLength(1));
    expect(find.textContaining('Pembelian Premium tidak ditemukan'),
        findsOneWidget);
  });
}
