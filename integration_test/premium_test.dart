// Premium must work right after a purchase and for users who were already
// Premium. RevenueCat is the fake backend from support/test_app.dart, so the
// real SubscriptionCubit decides the status from the entitlement it reads.
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:terator/persentations/account/screens/account_create_screen.dart';
import 'package:terator/persentations/ads/widgets/banner_ad_widget.dart';
import 'package:terator/persentations/letters/screens/letter_choose_account_screen.dart';
import 'package:terator/persentations/letters/screens/letter_variable_form_screen.dart';
import 'package:terator/repositories/kop_surat_repository.dart';

import 'support/test_app.dart';

String get _premiumKey =>
    allTemplates.firstWhere((l) => isPremiumTemplate(l['key']))['key']
        as String;

const _locked = 'Template ini khusus pengguna Premium';

// skipOffstage: false because an unloaded banner is a zero-size box the
// finder would otherwise skip, which would make "findsNothing" meaningless.
final Finder _bannerUis = find.byType(BannerAdWidgetUI, skipOffstage: false);

int _adCalls() => callsTo('google_mobile_ads').length;

Future<void> _visitAllTabs(WidgetTester tester) async {
  for (final tab in ['File Saya', 'Akun Surat', 'Pengaturan', 'Beranda']) {
    await openTab(tester, tab);
    await settle(tester);
  }
}

bool _formOrChooserOpen() =>
    find.byType(LetterVariableFormScreen).evaluate().isNotEmpty ||
    find.byType(LetterChooseAccountScreen).evaluate().isNotEmpty;

void main() {
  initHarness();

  group('already Premium at launch', () {
    setUp(() => resetState(prefs: {'onboarding_done': true}, premium: true));

    testWidgets('no ads on any tab', (tester) async {
      await pumpApp(tester);
      await _visitAllTabs(tester);
      expect(_bannerUis, findsNothing);
      expect(_adCalls(), 0);
    });

    testWidgets('premium templates open without the gate', (tester) async {
      final semantics = tester.ensureSemantics();
      await pumpApp(tester);
      expect(find.bySemanticsLabel('Status Premium'), findsOneWidget);
      await openTemplateFromBeranda(tester, _premiumKey);
      expect(find.text(_locked), findsNothing);
      await tapOn(tester, find.text('Gunakan template ini'));
      expect(premiumGateSheet, findsNothing);
      expect(_formOrChooserOpen(), isTrue);
      semantics.dispose();
    });

    testWidgets('no ad is requested while the status is still loading',
        (tester) async {
      final hold = FakeRevenueCat.holdCustomerInfo = Completer<void>();
      await pumpApp(tester);
      expect(_bannerUis, findsNothing);
      expect(_adCalls(), 0);

      hold.complete();
      await settle(tester);
      expect(_bannerUis, findsNothing);
      expect(_adCalls(), 0);
    });
  });

  group('free user', () {
    setUp(() => resetState(prefs: {'onboarding_done': true}));

    testWidgets('sees ads, and they go away after upgrading', (tester) async {
      await pumpApp(tester);
      // Beranda's banner sits below the fold of a lazy list; Akun Surat's is
      // near the top.
      await openTab(tester, 'Akun Surat');
      expect(_bannerUis, findsWidgets);
      expect(_adCalls(), greaterThan(0));

      await FakeRevenueCat.push(tester, premium: true);
      expect(_bannerUis, findsNothing);
    });

    testWidgets('premium template shows the gate', (tester) async {
      await pumpApp(tester);
      await openTemplateFromBeranda(tester, _premiumKey);
      expect(find.text(_locked), findsOneWidget);
      await tapOn(tester, find.text('Gunakan template ini'));
      expect(premiumGateSheet, findsOneWidget);
      expect(_formOrChooserOpen(), isFalse);
    });

    testWidgets('Premium arriving while the detail is open unlocks it',
        (tester) async {
      await pumpApp(tester);
      await openTemplateFromBeranda(tester, _premiumKey);
      await pumpUntilFound(tester, find.text('Pratinjau gagal dimuat'));
      final previews = callsTo('convertHtmlToPdf').length;
      expect(find.text(_locked), findsOneWidget);

      // Bought on another device / renewed: the SDK pushes the new status.
      await FakeRevenueCat.push(tester, premium: true);
      await pumpUntilGone(tester, find.text(_locked));
      // The preview is rendered again for the Premium user.
      await pumpUntilFound(tester, find.text('Pratinjau gagal dimuat'));
      expect(callsTo('convertHtmlToPdf').length, previews + 1);

      await tapOn(tester, find.text('Gunakan template ini'));
      expect(premiumGateSheet, findsNothing);
      expect(_formOrChooserOpen(), isTrue);
    });

    testWidgets('buying from the account-limit gate opens the form',
        (tester) async {
      await seedAccounts(tester, [
        for (var i = 1; i <= 4; i++) {...sampleAccount, 'name': 'Akun $i'},
      ]);
      await pumpApp(tester);
      await openTab(tester, 'Akun Surat');
      await pumpUntilFound(tester, find.text('Akun 4'));

      FakeRevenueCat.paywallResult = 'PURCHASED';
      await tapOn(tester, find.text('Tambah akun'));
      await tapOn(tester, find.text('Lihat paket Premium'));
      await pumpUntilFound(tester, find.byType(AccountCreateScreen));
      expect(callsTo('presentPaywallIfNeeded'), hasLength(1));
    });

    testWidgets('cancelling the account-limit paywall does not open the form',
        (tester) async {
      await seedAccounts(tester, [
        for (var i = 1; i <= 4; i++) {...sampleAccount, 'name': 'Akun $i'},
      ]);
      await pumpApp(tester);
      await openTab(tester, 'Akun Surat');
      await pumpUntilFound(tester, find.text('Akun 4'));

      await tapOn(tester, find.text('Tambah akun'));
      await tapOn(tester, find.text('Lihat paket Premium'));
      expect(callsTo('presentPaywallIfNeeded'), hasLength(1));
      expect(find.byType(AccountCreateScreen), findsNothing);
    });

    testWidgets('buying from the kop gate in File Saya applies the kop',
        (tester) async {
      await resetState(prefs: {
        'onboarding_done': true,
        'kop_surat_config': '{"institution_name":"PT Maju Bersama"}',
      });
      await seedLetters(tester, [
        (
          name: templateTitle(allTemplates.first['key']),
          title: 'Surat lama',
          createdAt: '2026-12-07 10:12:00',
          html: '<p>ISI</p>',
        ),
      ]);
      await pumpApp(tester);
      await openTab(tester, 'File Saya');
      await pumpUntilFound(tester, find.text('Surat lama'));
      await tapOn(tester, find.byTooltip('Opsi surat'));

      FakeRevenueCat.paywallResult = 'PURCHASED';
      await tapOn(tester, find.byType(Switch));
      await tapOn(tester, find.text('Lihat paket Premium'));
      await pumpUntilFound(tester,
          find.byWidgetPredicate((w) => w is Switch && w.value == true));
      final html =
          (await queryTable(tester, 'letters')).single['html'] as String;
      expect(KopSuratRepository.hasKop(html), isTrue);
      expect(html, contains('PT Maju Bersama'));
    });
  });
}
