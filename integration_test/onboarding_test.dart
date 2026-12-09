import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:terator/persentations/navbar.dart';
import 'package:terator/persentations/onboarding/screens/onboarding_screen.dart';

import 'support/test_app.dart';

void main() {
  initHarness();

  testWidgets('first launch: account step, kop step, then Beranda',
      (tester) async {
    await resetState();
    await pumpApp(tester, showOnboarding: true);

    expect(find.text('Langkah 1 dari 3'), findsOneWidget);
    expect(find.byType(Navbar), findsNothing);

    // An Akun Surat is required before moving on.
    await tapOn(tester, find.text('Lanjut'));
    expect(find.text('Buat Akun Surat dulu sebelum lanjut.'), findsOneWidget);
    expect(find.text('Langkah 1 dari 3'), findsOneWidget);

    await tapOn(tester, find.widgetWithText(FilledButton, 'Buat Akun Surat'));
    expect(find.text('Tambah akun surat'), findsOneWidget);
    await fillAndSaveAccountForm(tester, name: 'Siti Rahmawati');

    // Back on the guide, which moved on to the kop step by itself.
    await pumpUntilFound(tester, find.text('Langkah 2 dari 3'));
    expect(find.text('Atur kop surat'), findsWidgets);
    final accounts = await queryTable(tester, 'accounts');
    expect(accounts.single['name'], 'Siti Rahmawati');

    // Going back shows the account as done.
    await tapOn(tester, find.text('Kembali'));
    expect(find.textContaining('1 akun tersimpan'), findsOneWidget);
    await tapOn(tester, find.text('Lanjut'));

    // Kop is optional for free users.
    expect(find.textContaining('baru tampil di surat setelah upgrade'),
        findsOneWidget);
    await tapOn(tester, find.text('Lewati langkah ini'));
    expect(find.text('Langkah 3 dari 3'), findsOneWidget);
    expect(find.text('Pilih kategori surat'), findsOneWidget);

    expect(await prefValue(tester, OnboardingScreen.doneKey), isNull);
    await tapOn(tester, find.text('Mulai buat surat'));

    expect(find.byType(Navbar), findsOneWidget);
    expect(find.text('Bikin surat apa hari ini?'), findsOneWidget);
    expect(find.byType(OnboardingScreen), findsNothing);
    expect(await prefValue(tester, OnboardingScreen.doneKey), isTrue);
  });

  testWidgets('"Lewati" goes straight to Beranda and is remembered',
      (tester) async {
    await resetState();
    await pumpApp(tester, showOnboarding: true);
    expect(find.text('Langkah 1 dari 3'), findsOneWidget);

    await tapOn(tester, find.text('Lewati'));
    expect(find.text('Bikin surat apa hari ini?'), findsOneWidget);
    expect(await prefValue(tester, OnboardingScreen.doneKey), isTrue);

    // Next launch: main() decides from the saved flag.
    final done = await tester.runAsync(OnboardingScreen.isDone);
    await tester.pumpWidget(const SizedBox());
    await pumpApp(tester, showOnboarding: !done!);
    expect(find.byType(OnboardingScreen), findsNothing);
    expect(find.text('Bikin surat apa hari ini?'), findsOneWidget);
  });

  testWidgets('a category picked in the last step opens its templates',
      (tester) async {
    await resetState();
    await seedAccounts(tester, [sampleAccount]);
    await pumpApp(tester, showOnboarding: true);
    // With an account already saved, step 1 is done.
    await pumpUntilFound(tester, find.textContaining('1 akun tersimpan'));
    await tapOn(tester, find.text('Lanjut'));
    await tapOn(tester, find.text('Lewati langkah ini'));

    await tapOn(tester, find.text('Pekerjaan'));
    expect(find.text('Surat Pekerjaan'), findsOneWidget);
    expect(find.textContaining(RegExp(r'^\d+ template$')), findsOneWidget);
    // Starting on a template counts as finishing the guide.
    expect(await prefValue(tester, OnboardingScreen.doneKey), isTrue);
  });
}
