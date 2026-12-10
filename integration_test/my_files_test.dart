// File Saya tab: saved letters (seeded through LetterRepository), search,
// category chips, options sheet (preview, rename, delete, kop), empty state
// and paging.
//
// Not covered on flutter-tester: "Unduh PDF" / "Bagikan PDF" (WebView
// HTML-to-PDF converter + native file saver / share sheet) and "Edit isi
// surat" (InAppWebView editor). The preview screen is opened and the HTML it
// sends to the converter is checked; its PDFView cannot render here.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:terator/persentations/my_files/screens/letter_preview_screen.dart';
import 'package:terator/repositories/kop_surat_repository.dart';
import 'package:terator/utils/category_chips.dart';

import 'support/test_app.dart';

String _title(int category, [int index = 0]) =>
    (categories[category]['letters'] as List)[index]['title'] as String;

String _label(int category) => categoryLabelOf(
    (categories[category]['letters'] as List).first['key'] as String);

Future<void> _seedThree(WidgetTester tester) => seedLetters(tester, [
      (
        name: _title(0),
        title: 'Izin anak sakit',
        createdAt: '2026-12-07 10:12:00',
        html: '<p>ISI-SURAT-SEKOLAH</p>',
      ),
      (
        name: _title(1),
        title: 'Lamaran PT Sinar Digital',
        createdAt: '2026-12-06 07:40:00',
        html: '<p>ISI-SURAT-PEKERJAAN</p>',
      ),
      (
        name: _title(2),
        title: 'Domisili untuk bank',
        createdAt: '2026-11-28 01:05:00',
        html: '<p>ISI-SURAT-DESA</p>',
      ),
    ]);

Future<void> _openFiles(WidgetTester tester) async {
  await pumpApp(tester);
  await openTab(tester, 'File Saya');
}

/// Taps a filter chip, scrolling the lazily built chip row to it first.
Future<void> _tapChip(WidgetTester tester, String label,
    {bool back = false}) async {
  await tester.scrollUntilVisible(find.text(label), back ? -80 : 80,
      scrollable: find.descendant(
          of: find.byType(CategoryChips), matching: find.byType(Scrollable)));
  await tapOn(tester, find.text(label));
}

/// Opens the options sheet of the letter titled [title].
Future<void> _options(WidgetTester tester, String title) async {
  final row = find.ancestor(of: find.text(title), matching: find.byType(Row));
  await tapOn(tester,
      find.descendant(of: row.first, matching: find.byTooltip('Opsi surat')));
  expect(find.text('Lihat surat'), findsOneWidget);
}

void main() {
  initHarness();

  setUp(() => resetState(prefs: {'onboarding_done': true}));

  testWidgets('empty state leads to Beranda', (tester) async {
    await _openFiles(tester);
    await pumpUntilFound(tester, find.text('Belum ada surat'));
    await tapOn(tester, find.text('Buat surat'));
    expect(find.text('Bikin surat apa hari ini?'), findsOneWidget);
  });

  testWidgets('lists saved letters newest first, with template and date',
      (tester) async {
    await _seedThree(tester);
    await _openFiles(tester);
    await pumpUntilFound(tester, find.text('Izin anak sakit'));

    final y = [
      'Izin anak sakit',
      'Lamaran PT Sinar Digital',
      'Domisili untuk bank',
    ].map((t) => tester.getTopLeft(find.text(t)).dy).toList();
    expect(y, orderedEquals([...y]..sort()));
    expect(find.text(_title(1)), findsOneWidget);
    expect(find.text('6 Des 2026'), findsOneWidget);
    expect(find.text('28 Nov 2026'), findsOneWidget);
  });

  testWidgets('search by file name and by template name', (tester) async {
    await _seedThree(tester);
    await _openFiles(tester);
    await pumpUntilFound(tester, find.text('Izin anak sakit'));
    final search = fieldLabeledHint('Cari nama file atau jenis surat');

    await tester.enterText(search, 'sinar digital');
    await pumpUntilGone(tester, find.text('Izin anak sakit'));
    expect(find.text('Lamaran PT Sinar Digital'), findsOneWidget);
    expect(find.text('Domisili untuk bank'), findsNothing);

    // Template name (the `name` column) matches too.
    await tester.enterText(search, _title(2));
    await pumpUntilFound(tester, find.text('Domisili untuk bank'));
    expect(find.text('Lamaran PT Sinar Digital'), findsNothing);

    await tester.enterText(search, 'tidak ada surat ini');
    await pumpUntilFound(tester, find.text('Surat tidak ditemukan'));
    expect(find.text('Belum ada surat'), findsNothing);
  });

  testWidgets('category chips filter by template category', (tester) async {
    await _seedThree(tester);
    await _openFiles(tester);
    await pumpUntilFound(tester, find.text('Izin anak sakit'));

    await _tapChip(tester, _label(1));
    await pumpUntilGone(tester, find.text('Izin anak sakit'));
    expect(find.text('Lamaran PT Sinar Digital'), findsOneWidget);
    expect(find.text('Domisili untuk bank'), findsNothing);

    await _tapChip(tester, _label(3));
    await pumpUntilFound(tester, find.text('Surat tidak ditemukan'));

    await _tapChip(tester, 'Semua', back: true);
    await pumpUntilFound(tester, find.text('Izin anak sakit'));
    expect(find.text('Lamaran PT Sinar Digital'), findsOneWidget);
    expect(find.text('Domisili untuk bank'), findsOneWidget);
  });

  testWidgets('rename a letter from the options sheet', (tester) async {
    await _seedThree(tester);
    await _openFiles(tester);
    await pumpUntilFound(tester, find.text('Domisili untuk bank'));

    await _options(tester, 'Domisili untuk bank');
    await tapOn(tester, find.text('Ubah nama'));
    expect(find.text('Ubah nama surat'), findsOneWidget);
    final field = fieldLabeled('Nama file');
    expect(tester.widget<TextField>(field).controller!.text,
        'Domisili untuk bank');

    // Empty name is refused with a toast; the sheet stays.
    await tester.enterText(field, '   ');
    await tapOn(tester, find.text('Simpan nama'));
    expect(callsTo('showToast'), hasLength(1));
    expect(find.text('Ubah nama surat'), findsOneWidget);

    await tester.enterText(field, 'Domisili KPR');
    await tapOn(tester, find.text('Simpan nama'));
    await pumpUntilFound(tester, find.text('Domisili KPR'));
    expect(find.text('Nama surat diubah'), findsOneWidget);
    expect(find.text('Domisili untuk bank'), findsNothing);

    final rows = await queryTable(tester, 'letters');
    expect(rows.map((r) => r['title']),
        containsAll(['Domisili KPR', 'Izin anak sakit']));
    expect(rows.map((r) => r['title']), isNot(contains('Domisili untuk bank')));
  });

  testWidgets('delete a letter, cancel first', (tester) async {
    await _seedThree(tester);
    await _openFiles(tester);
    await pumpUntilFound(tester, find.text('Izin anak sakit'));

    await _options(tester, 'Izin anak sakit');
    await tapOn(tester, find.text('Hapus surat'));
    expect(find.text('Hapus surat ini?'), findsOneWidget);
    await tapOn(tester, find.text('Batal'));
    expect(await queryTable(tester, 'letters'), hasLength(3));

    await _options(tester, 'Izin anak sakit');
    await tapOn(tester, find.text('Hapus surat'));
    await tapOn(tester, find.text('Hapus'));
    await pumpUntilGone(tester, find.text('Izin anak sakit'));
    expect(find.text('Surat dihapus'), findsOneWidget);
    final rows = await queryTable(tester, 'letters');
    expect(rows.map((r) => r['title']),
        unorderedEquals(['Lamaran PT Sinar Digital', 'Domisili untuk bank']));
  });

  testWidgets('"Lihat surat" previews the stored HTML', (tester) async {
    await _seedThree(tester);
    await _openFiles(tester);
    await pumpUntilFound(tester, find.text('Lamaran PT Sinar Digital'));

    await _options(tester, 'Lamaran PT Sinar Digital');
    await tapOn(tester, find.text('Lihat surat'));
    expect(find.byType(LetterPreviewScreen), findsOneWidget);
    await pumpUntilFound(tester, find.text('Pratinjau gagal dibuat'));
    final html = (callsTo('convertHtmlToPdf').single.arguments as Map)['html'];
    expect(html, contains('ISI-SURAT-PEKERJAAN'));
  });

  testWidgets('kop switch on a saved letter is gated for free users',
      (tester) async {
    await _seedThree(tester);
    await _openFiles(tester);
    await pumpUntilFound(tester, find.text('Izin anak sakit'));

    await _options(tester, 'Izin anak sakit');
    await tapOn(tester, find.byType(Switch));
    expect(premiumGateSheet, findsOneWidget);
    final html = (await queryTable(tester, 'letters'))
        .firstWhere((r) => r['title'] == 'Izin anak sakit')['html'] as String;
    expect(KopSuratRepository.hasKop(html), isFalse);
  });

  testWidgets('premium: kop switch adds and removes the kop in the HTML',
      (tester) async {
    await resetState(
      prefs: {
        'onboarding_done': true,
        'kop_surat_config': '{"institution_name":"PT Maju Bersama"}',
      },
      premium: true,
    );
    await _seedThree(tester);
    await _openFiles(tester);
    await pumpUntilFound(tester, find.text('Izin anak sakit'));

    Future<String> storedHtml() async => (await queryTable(tester, 'letters'))
        .firstWhere((r) => r['title'] == 'Izin anak sakit')['html'] as String;

    await _options(tester, 'Izin anak sakit');
    await tapOn(tester, find.byType(Switch));
    await pumpUntilFound(
        tester, find.byWidgetPredicate((w) => w is Switch && w.value == true));
    var html = await storedHtml();
    expect(KopSuratRepository.hasKop(html), isTrue);
    expect(html, contains('PT Maju Bersama'));
    expect(html, contains('ISI-SURAT-SEKOLAH'));

    await tapOn(tester, find.byType(Switch));
    await pumpUntilFound(
        tester, find.byWidgetPredicate((w) => w is Switch && w.value == false));
    html = await storedHtml();
    expect(KopSuratRepository.hasKop(html), isFalse);
    expect(html, '<p>ISI-SURAT-SEKOLAH</p>');
  });

  testWidgets('scrolling to the end loads the next page', (tester) async {
    await seedLetters(tester, [
      for (var i = 1; i <= 12; i++)
        (
          name: _title(0),
          title: 'Surat nomor $i',
          createdAt: '2026-11-${i.toString().padLeft(2, '0')} 08:00:00',
          html: '<p>$i</p>',
        ),
    ]);
    await _openFiles(tester);
    await pumpUntilFound(tester, find.text('Surat nomor 12'));
    // Newest first, 10 per page: the two oldest are not loaded yet.
    expect(find.text('Surat nomor 3', skipOffstage: false), findsOneWidget);
    expect(find.text('Surat nomor 2', skipOffstage: false), findsNothing);

    await tester.fling(
        find.byType(CustomScrollView), const Offset(0, -3000), 3000);
    await settle(tester);
    await tester.fling(
        find.byType(CustomScrollView), const Offset(0, -3000), 3000);
    await pumpUntilFound(
        tester, find.text('Surat nomor 1', skipOffstage: false));
    expect(find.text('Surat nomor 2', skipOffstage: false), findsOneWidget);
  });
}
