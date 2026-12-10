// Pengaturan tab: premium status and restore, Kop surat (free vs premium:
// fields, design, save), Panduan aplikasi, FAQ, Tentang, Disclaimer and the
// external links.
//
// Not covered on flutter-tester: picking a kop logo (image_picker opens the
// native gallery). Logos are covered by KopSuratRepository on device only.
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:terator/persentations/kop_surat/screens/kop_design_screen.dart';
import 'package:terator/persentations/kop_surat/screens/kop_surat_screen.dart';
import 'package:terator/persentations/onboarding/screens/onboarding_screen.dart';
import 'package:terator/persentations/settings/screens/setting_screen.dart';

import 'support/test_app.dart';

Future<void> _openSettings(WidgetTester tester) async {
  await pumpApp(tester);
  await openTab(tester, 'Pengaturan');
  expect(find.byType(SettingScreen), findsOneWidget);
}

Future<Map<String, dynamic>?> _savedKop(WidgetTester tester) async {
  final raw = await prefValue(tester, 'kop_surat_config') as String?;
  return raw == null ? null : jsonDecode(raw) as Map<String, dynamic>;
}

/// Scrolls the settings list until [finder] is built and visible.
Future<void> _scrollTo(WidgetTester tester, Finder finder, {bool up = false}) =>
    tester.scrollUntilVisible(finder, up ? -200 : 200,
        scrollable: find
            .descendant(
                of: find.byType(SettingScreen),
                matching: find.byType(Scrollable))
            .first);

List<String> _launchedUrls() => callsTo('launch')
    .map((c) => (c.arguments as Map)['url'] as String)
    .toList();

void main() {
  initHarness();

  setUp(() => resetState(prefs: {'onboarding_done': true}));

  testWidgets('free user: status card, premium sheet, failed restore',
      (tester) async {
    await _openSettings(tester);
    expect(find.text('Anda memakai versi gratis'), findsOneWidget);

    await tapOn(tester, find.text('Lihat paket Premium'));
    expect(premiumGateSheet, findsOneWidget);
    await dismissSheet(tester);

    await tapOn(tester, find.text('Pulihkan pembelian'));
    expect(callsTo('restorePurchases'), hasLength(1));
    expect(find.textContaining('Pembelian Premium tidak ditemukan'),
        findsOneWidget);
    await _scrollTo(tester, find.text('Anda memakai versi gratis'), up: true);
  });

  testWidgets('restoring a purchase turns Premium on everywhere',
      (tester) async {
    final semantics = tester.ensureSemantics();
    await _openSettings(tester);
    expect(find.bySemanticsLabel('Lihat paket Premium'), findsWidgets);
    // Bought on another device: the store now reports the entitlement.
    FakeRevenueCat.premium = true;
    await tapOn(tester, find.text('Pulihkan pembelian'));

    expect(find.text('Pembelian dipulihkan, Premium aktif'), findsOneWidget);
    await _scrollTo(tester, find.text('Premium aktif'), up: true);
    expect(find.text('Lihat paket Premium'), findsNothing);
    // The app bar chip turned into the status badge.
    expect(find.bySemanticsLabel('Status Premium'), findsOneWidget);
    semantics.dispose();
  });

  testWidgets('premium user sees the active status', (tester) async {
    await resetState(prefs: {'onboarding_done': true}, premium: true);
    await _openSettings(tester);
    expect(find.text('Premium aktif'), findsOneWidget);
    expect(find.text('Anda memakai versi gratis'), findsNothing);
  });

  testWidgets('free user can set up the kop surat, with a premium notice',
      (tester) async {
    await _openSettings(tester);
    await tapOn(tester, find.text('Kop surat'));
    expect(find.byType(KopSuratScreen), findsOneWidget);
    await pumpUntilFound(tester, find.text('Simpan kop surat'));
    expect(
        find.textContaining('Kop baru dipakai di surat setelah '
            'berlangganan Premium'),
        findsOneWidget);

    await tapOn(tester, find.text('Lihat Premium'));
    expect(premiumGateSheet, findsOneWidget);
    await dismissSheet(tester);

    // Nothing filled: refused.
    await tapOn(tester, find.text('Simpan kop surat'));
    expect(find.text('Isi minimal logo atau nama instansi'), findsOneWidget);
    expect(find.byType(KopSuratScreen), findsOneWidget);
    expect(await _savedKop(tester), isNull);

    await tester.enterText(fieldLabeled('Nama instansi'), 'PT Maju Bersama');
    await tapOn(tester, find.text('Simpan kop surat'));
    expect(find.byType(KopSuratScreen), findsNothing);
    expect(find.textContaining('Berlangganan Premium untuk memakainya'),
        findsOneWidget);
    expect((await _savedKop(tester))!['institution_name'], 'PT Maju Bersama');
  });

  testWidgets('premium user: fill the kop, pick a design, save, reopen',
      (tester) async {
    await resetState(prefs: {'onboarding_done': true}, premium: true);
    await _openSettings(tester);
    await tapOn(tester, find.text('Kop surat'));
    await pumpUntilFound(tester, find.text('Simpan kop surat'));
    expect(find.textContaining('Kop baru dipakai di surat'), findsNothing);

    await tester.enterText(fieldLabeled('Nama instansi'), 'PT Maju Bersama');
    await tester.enterText(
        fieldLabeled('Sub-judul atau tagline (opsional)'), 'Divisi SDM');
    await tester.enterText(fieldLabeled('Alamat'), 'Jl. Merdeka No. 17');
    await tester.enterText(fieldLabeled('No. telepon'), '(021) 1234567');
    await tester.enterText(fieldLabeled('Email'), 'info@majubersama.co.id');
    await tester.enterText(fieldLabeled('Website'), 'www.majubersama.co.id');
    await tester.pumpAndSettle();
    // The live design preview follows the fields.
    expect(find.text('PT Maju Bersama'), findsWidgets);

    await scrollToFind(tester, find.text('Ketuk untuk memilih desain lain'),
        screen: KopSuratScreen);
    expect(find.text('Klasik'), findsOneWidget);
    await tapOn(tester, find.text('Ketuk untuk memilih desain lain'));
    expect(find.byType(KopDesignScreen), findsOneWidget);
    await scrollToFind(tester, find.text('Modern'), screen: KopDesignScreen);
    await tapOn(tester, find.text('Modern'));
    await tapOn(tester, find.text('Simpan desain'));
    expect(find.byType(KopDesignScreen), findsNothing);
    expect(find.text('Desain kop surat tersimpan'), findsOneWidget);
    expect(find.text('Modern'), findsOneWidget);
    expect(find.text('Klasik'), findsNothing);

    await tapOn(tester, find.text('Simpan kop surat'));
    expect(find.text('Kop surat tersimpan'), findsOneWidget);
    final kop = (await _savedKop(tester))!;
    expect(kop['institution_name'], 'PT Maju Bersama');
    expect(kop['subtitle'], 'Divisi SDM');
    expect(kop['address'], 'Jl. Merdeka No. 17');
    expect(kop['telephone'], '(021) 1234567');
    expect(kop['email'], 'info@majubersama.co.id');
    expect(kop['website'], 'www.majubersama.co.id');
    expect(kop['design_id'], 'modern');

    // Reopened: the saved values are loaded back.
    await tapOn(tester, find.text('Kop surat'));
    await pumpUntilFound(tester, find.text('Simpan kop surat'));
    expect(find.text('Divisi SDM'), findsWidgets);
    await scrollToFind(tester, find.text('Modern'), screen: KopSuratScreen);
  });

  testWidgets('Panduan aplikasi reopens the guide and closes back',
      (tester) async {
    await _openSettings(tester);
    await tapOn(tester, find.text('Panduan aplikasi'));
    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.text('Langkah 1 dari 3'), findsOneWidget);
    await tapOn(tester, find.text('Lewati'));
    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.byType(SettingScreen), findsOneWidget);
  });

  testWidgets('Panduan aplikasi ends with "Tutup panduan"', (tester) async {
    await seedAccounts(tester, [sampleAccount]);
    await _openSettings(tester);
    await tapOn(tester, find.text('Panduan aplikasi'));
    await pumpUntilFound(tester, find.textContaining('1 akun tersimpan'));
    await tapOn(tester, find.text('Lanjut'));
    await tapOn(tester, find.text('Lewati langkah ini'));
    await tapOn(tester, find.text('Tutup panduan'));
    expect(find.byType(SettingScreen), findsOneWidget);
  });

  testWidgets('FAQ answers open in place', (tester) async {
    await _openSettings(tester);
    await tapOn(tester, find.text('Pertanyaan umum (FAQ)'));
    expect(find.text('Pertanyaan umum'), findsOneWidget);
    const answer = 'Bisa. Surat yang sudah dibuat bisa diunduh sebagai PDF';
    expect(find.textContaining(answer), findsNothing);
    await tapOn(tester, find.text('Apakah surat bisa diunduh?'));
    expect(find.textContaining(answer), findsOneWidget);
  });

  testWidgets('Tentang aplikasi shows the version and opens the website',
      (tester) async {
    await _openSettings(tester);
    await _scrollTo(tester, find.text('Terator versi 1.7.2'));
    await _scrollTo(tester, find.text('Tentang aplikasi'), up: true);

    await tapOn(tester, find.text('Tentang aplikasi'));
    expect(find.text('Template Surat Generator · versi 1.7.2'), findsOneWidget);
    await tapOn(tester, find.text('PT Nexadream Inovasi Digital'));
    expect(_launchedUrls().single, contains('nexadream'));
  });

  testWidgets('Disclaimer', (tester) async {
    await _openSettings(tester);
    await tapOn(tester, find.text('Disclaimer'));
    expect(find.text('Ketentuan penggunaan'), findsOneWidget);
  });

  testWidgets('Cek pembaruan and Aplikasi lainnya open Google Play',
      (tester) async {
    await _openSettings(tester);
    await tapOn(tester, find.text('Cek pembaruan'));
    await tapOn(tester, find.text('Aplikasi lainnya'));
    expect(_launchedUrls(), [
      'https://play.google.com/store/apps/details?id=com.caraguna.terator',
      'https://play.google.com/store/apps/dev?id=8918426189046119136',
    ]);
  });
}
