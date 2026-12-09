// "Buat surat" flow: detail → Isi data surat → Pilih akun surat.
//
// The flow stops before LetterEditorScreen: its HtmlEditor
// (html_editor_enhanced) is an InAppWebView platform view, which has no
// implementation on flutter-tester and cannot be built there. What the
// editor receives (template key, filled variables, account, signature flag)
// is checked on the LetterChooseAccountScreen that hands it over. Saving
// (PDF export + `letters` insert) is covered on device only; the stored
// letters themselves are exercised in my_files_test.dart.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:terator/data/letter_data.dart';
import 'package:terator/models/letter_variable.dart';
import 'package:terator/persentations/letters/screens/letter_choose_account_screen.dart';
import 'package:terator/persentations/letters/screens/letter_detail_screen.dart';
import 'package:terator/persentations/letters/screens/letter_variable_form_screen.dart';
import 'package:terator/persentations/navbar.dart';

import '../test/support/legacy_db.dart' show legacySignatureBase64;
import 'support/test_app.dart';

bool _hasText(String key) => LetterData.variables(key)
    .any((v) => v.type == LetterVariableType.text);

/// A free template with at least one plain text variable.
final String _formKey = allTemplates
    .map((l) => l['key'] as String)
    .firstWhere((k) => !isPremiumTemplate(k) && _hasText(k));

/// A free template without variables, if the registry has one.
final String? _noVarsKey = allTemplates
    .map((l) => l['key'] as String)
    .where((k) => !isPremiumTemplate(k) && LetterData.variables(k).isEmpty)
    .firstOrNull;

LetterChooseAccountScreen _chooser(WidgetTester tester) =>
    tester.widget(find.byType(LetterChooseAccountScreen));

FilledButton _openEditorButton(WidgetTester tester) => tester.widget(
    find.ancestor(
        of: find.text('Buka editor surat'), matching: find.byType(FilledButton)));

Future<void> _openForm(WidgetTester tester) async {
  await pumpApp(tester);
  await openTemplateFromBeranda(tester, _formKey);
  await tapOn(tester, find.text('Gunakan template ini'));
  expect(find.byType(LetterVariableFormScreen), findsOneWidget);
}

Future<void> main() async {
  initHarness();
  // `skip:` below reads the registry, which renders dates in id_ID.
  await initializeDateFormatting('id_ID', null);

  setUp(() => resetState(prefs: {'onboarding_done': true}));

  testWidgets('filled variables are handed to the account step',
      (tester) async {
    await _openForm(tester);
    final variables = LetterData.variables(_formKey);
    final textVar =
        variables.firstWhere((v) => v.type == LetterVariableType.text);

    expect(find.text('Isi data surat'), findsOneWidget);
    expect(find.text(templateTitle(_formKey)), findsOneWidget);
    expect(find.text('0 dari ${variables.length} isian terisi'),
        findsOneWidget);

    await tester.enterText(fieldLabeled(textVar.label), '  Nilai uji  ');
    await tester.pumpAndSettle();
    expect(find.text('1 dari ${variables.length} isian terisi'),
        findsOneWidget);

    await tapOn(tester, find.text('Lanjut pilih akun'));
    expect(find.byType(LetterChooseAccountScreen), findsOneWidget);
    expect(_chooser(tester).keyLetter, _formKey);
    // Trimmed, and only the filled field is passed on.
    expect(_chooser(tester).vars, {textVar.key: 'Nilai uji'});
  });

  testWidgets('"Lewati" passes no variables', (tester) async {
    await _openForm(tester);
    final textVar = LetterData.variables(_formKey)
        .firstWhere((v) => v.type == LetterVariableType.text);
    await tester.enterText(fieldLabeled(textVar.label), 'Diabaikan');
    await tester.pumpAndSettle();

    await tapOn(tester, find.text('Lewati'));
    expect(find.byType(LetterChooseAccountScreen), findsOneWidget);
    expect(_chooser(tester).vars, isEmpty);
  });

  testWidgets('no Akun Surat yet: the empty state leads to Akun Surat tab',
      (tester) async {
    await _openForm(tester);
    await tapOn(tester, find.text('Lewati'));
    await pumpUntilFound(tester, find.text('Belum ada akun surat'));

    await tapOn(tester, find.text('Buat akun surat'));
    expect(find.byType(Navbar), findsOneWidget);
    expect(find.text('Data diri yang otomatis mengisi setiap surat.'),
        findsOneWidget);
    // The template screens were replaced, not stacked under the tab.
    expect(find.byType(LetterDetailScreen), findsNothing);
    expect(find.byType(LetterVariableFormScreen), findsNothing);
    expect(Navigator.of(tester.element(find.byType(Navbar))).canPop(),
        isFalse);
  });

  testWidgets('choosing between accounts, with and without signature',
      (tester) async {
    await seedAccounts(tester, [
      {...sampleAccount, 'signature_image': legacySignatureBase64},
      {
        'name': 'Budi Santoso',
        'telephone': '0857-1122-3344',
        'letter_city_written': 'Malang',
      },
    ]);
    await _openForm(tester);
    await tapOn(tester, find.text('Lewati'));
    await pumpUntilFound(tester, find.text('Budi Santoso'));

    expect(find.text('Siti Rahmawati'), findsOneWidget);
    // Nothing chosen yet.
    expect(_openEditorButton(tester).onPressed, isNull);
    expect(find.text('Pakai tanda tangan'), findsNothing);

    await tapOn(tester, find.text('Siti Rahmawati'));
    expect(_openEditorButton(tester).onPressed, isNotNull);
    expect(find.text('Pakai tanda tangan'), findsOneWidget);
    expect(tester.widget<Switch>(find.byType(Switch)).value, isTrue);
    await tapOn(tester, find.byType(Switch));
    expect(tester.widget<Switch>(find.byType(Switch)).value, isFalse);

    // An account without a signature has no signature option.
    await tapOn(tester, find.text('Budi Santoso'));
    expect(find.text('Pakai tanda tangan'), findsNothing);
    expect(_openEditorButton(tester).onPressed, isNotNull);
  });

  testWidgets('a single account is selected automatically', (tester) async {
    await seedAccounts(tester, [sampleAccount]);
    await _openForm(tester);
    await tapOn(tester, find.text('Lanjut pilih akun'));
    await pumpUntilFound(tester, find.text('Siti Rahmawati'));
    expect(_openEditorButton(tester).onPressed, isNotNull);
    expect(find.text('Pakai tanda tangan'), findsNothing);
  });

  testWidgets('a template without variables skips the form', (tester) async {
    await seedAccounts(tester, [sampleAccount]);
    await pumpApp(tester);
    await openTemplateFromBeranda(tester, _noVarsKey!);
    await tapOn(tester, find.text('Gunakan template ini'));
    expect(find.byType(LetterVariableFormScreen), findsNothing);
    expect(find.byType(LetterChooseAccountScreen), findsOneWidget);
    expect(_chooser(tester).vars, isEmpty);
  }, skip: _noVarsKey == null);
}
