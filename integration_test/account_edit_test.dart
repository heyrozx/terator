// Edit Akun Surat (1.8.1): delete from the app bar, the signature pad and its
// pen widths, and the template detail title sheet.
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/data/letter_data.dart';
import 'package:terator/persentations/account/screens/account_update_screen.dart';
import 'package:terator/utils/signature_pad.dart';

import 'support/test_app.dart';

Future<void> _openEdit(WidgetTester tester) async {
  await seedAccounts(tester, [sampleAccount]);
  await pumpApp(tester);
  await openTab(tester, 'Akun Surat');
  await pumpUntilFound(tester, find.text('Siti Rahmawati'));
  await tapOn(tester, find.text('Siti Rahmawati'));
  expect(find.byType(AccountUpdateScreen), findsOneWidget);
}

SignaturePadController _pad(WidgetTester tester) =>
    tester.widget<SignaturePad>(find.byType(SignaturePad)).controller;

/// Draws one stroke across the middle of the signing card.
Future<void> _sign(WidgetTester tester) async {
  final card = tester.getRect(find.byType(SignaturePad).first);
  final start = Offset(card.left + 60, card.top + 120);
  final gesture = await tester.startGesture(start);
  for (var i = 1; i <= 10; i++) {
    await gesture.moveTo(start + Offset(i * 20, (i.isEven ? -1 : 1) * 15));
  }
  await gesture.up();
  await tester.pump();
}

Future<void> main() async {
  initHarness();
  await initializeDateFormatting('id_ID', null);

  setUp(() => resetState(prefs: {'onboarding_done': true}));

  testWidgets('delete from the app bar asks first, then removes the account',
      (tester) async {
    await _openEdit(tester);

    await tapOn(tester, find.byTooltip('Hapus akun'));
    expect(find.text('Hapus akun ini?'), findsOneWidget);
    await tapOn(tester, find.text('Batal'));
    expect(find.byType(AccountUpdateScreen), findsOneWidget);
    expect(await queryTable(tester, 'accounts'), hasLength(1));

    await tapOn(tester, find.byTooltip('Hapus akun'));
    await tapOn(
        tester,
        find.descendant(
            of: find.byType(FilledButton), matching: find.text('Hapus akun')));
    await pumpUntilGone(tester, find.byType(AccountUpdateScreen));
    expect(find.text('Akun dihapus'), findsOneWidget);
    expect(await queryTable(tester, 'accounts'), isEmpty);
    await pumpUntilFound(tester, find.text('Belum ada akun surat'));
  });

  testWidgets('changing the pen width keeps the strokes and saves them',
      (tester) async {
    await _openEdit(tester);
    await tapOn(tester, find.text('Tanda tangan'));

    // Full-width card: as wide as the page minus its gutters.
    final screenWidth =
        tester.view.physicalSize.width / tester.view.devicePixelRatio;
    expect(tester.getSize(find.byType(SignaturePad)).width,
        greaterThan(screenWidth - 40));

    expect(_pad(tester).isEmpty, isTrue);
    await _sign(tester);
    expect(_pad(tester).isEmpty, isFalse);
    expect(_pad(tester).penWidth, 5);

    await tapOn(tester, find.text('Tebal'));
    expect(_pad(tester).penWidth, 8);
    expect(_pad(tester).isEmpty, isFalse, reason: 'strokes survive');

    await tapOn(tester, find.text('Tipis'));
    expect(_pad(tester).penWidth, 3);
    expect(_pad(tester).isEmpty, isFalse);

    await tapOn(tester, find.text('Simpan perubahan'));
    await pumpUntilGone(tester, find.byType(AccountUpdateScreen));
    final saved = (await queryTable(tester, 'accounts')).single;
    final png = base64.decode(saved['signature_image'] as String);
    // PNG magic number.
    expect(png.sublist(0, 4), [0x89, 0x50, 0x4E, 0x47]);
  });

  testWidgets('"Hapus tanda tangan" empties the pad', (tester) async {
    await _openEdit(tester);
    await tapOn(tester, find.text('Tanda tangan'));
    await _sign(tester);
    await tapOn(tester, find.text('Hapus tanda tangan'));
    expect(_pad(tester).isEmpty, isTrue);
  });

  testWidgets('tapping the template title shows its full title and description',
      (tester) async {
    await pumpApp(tester);
    const key = 'surat_keterangan_domisili';
    await openTemplateFromBeranda(tester, key);

    await tapOn(tester, find.byIcon(LucideIcons.chevronDown));
    expect(find.text(LetterData.description(key)!), findsOneWidget);
    await tapOn(tester, find.text('Tutup'));
    expect(find.text(LetterData.description(key)!), findsNothing);
  });
}
