// Akun Surat tab: create (with required-field validation), list, search,
// update, delete via the "⋯" menu, and the free-tier limit of 4 accounts.
import 'package:flutter_test/flutter_test.dart';
import 'package:terator/persentations/account/screens/account_create_screen.dart';
import 'package:terator/persentations/account/screens/account_update_screen.dart';

import 'support/test_app.dart';

Future<void> _openAccountTab(WidgetTester tester) async {
  await pumpApp(tester);
  await openTab(tester, 'Akun Surat');
}

void main() {
  initHarness();

  setUp(() => resetState(prefs: {'onboarding_done': true}));

  testWidgets('create an account: required fields, then it is listed',
      (tester) async {
    await _openAccountTab(tester);
    await pumpUntilFound(tester, find.text('Belum ada akun surat'));

    await tapOn(tester, find.text('Tambah akun'));
    expect(find.byType(AccountCreateScreen), findsOneWidget);

    // Nothing filled: stays on the form with errors on the first tab.
    await tapOn(tester, find.text('Simpan akun'));
    expect(
        find.text('Ada isian wajib yang masih kosong. Lengkapi kolom '
            'bertanda *.'),
        findsOneWidget);
    expect(find.text('Nama lengkap wajib diisi'), findsOneWidget);
    expect(find.text('Jenis kelamin wajib diisi'), findsOneWidget);
    expect(find.byType(AccountCreateScreen), findsOneWidget);

    // First tab filled: the form jumps to the contact tab still missing data.
    await tester.enterText(fieldLabeled('Nama lengkap *'), 'Siti Rahmawati');
    await tester.enterText(
        fieldLabeled('Tempat, tanggal lahir *'), 'Sidoarjo, 12 Mei 1998');
    await tester.enterText(fieldLabeled('Jenis kelamin *'), 'Perempuan');
    await tester.enterText(fieldLabeled('Jabatan'), 'Staf Administrasi');
    await tapOn(tester, find.text('Simpan akun'));
    expect(find.text('Nomor telepon wajib diisi'), findsOneWidget);
    expect(find.text('Kota tempat menulis surat wajib diisi'), findsOneWidget);
    expect(await queryTable(tester, 'accounts'), isEmpty);

    await tester.enterText(fieldLabeled('Nomor telepon *'), '0812-3456-7890');
    await tester.enterText(fieldLabeled('Email'), 'siti.rahma@gmail.com');
    await tester.enterText(
        fieldLabeled('Kota tempat menulis surat *'), 'Sidoarjo');
    await tapOn(tester, find.text('Simpan akun'));

    expect(find.byType(AccountCreateScreen), findsNothing);
    expect(find.text('Akun tersimpan'), findsOneWidget);
    await pumpUntilFound(tester, find.text('Siti Rahmawati'));
    // Row caption: position · city.
    expect(find.text('Staf Administrasi · Sidoarjo'), findsOneWidget);

    final row = (await queryTable(tester, 'accounts')).single;
    expect(row['name'], 'Siti Rahmawati');
    expect(row['gender'], 'Perempuan');
    expect(row['telephone'], '0812-3456-7890');
    expect(row['email'], 'siti.rahma@gmail.com');
    expect(row['position'], 'Staf Administrasi');
    expect(row['letter_city_written'], 'Sidoarjo');
    expect(row['signature_image'], isNull);
  });

  testWidgets('search filters by name, address, phone and email',
      (tester) async {
    await seedAccounts(tester, [
      sampleAccount,
      {
        'name': 'Budi Santoso',
        'address': 'Perum Griya Asri Blok C-12, Malang',
        'telephone': '0857-1122-3344',
        'letter_city_written': 'Malang',
      },
    ]);
    await _openAccountTab(tester);
    await pumpUntilFound(tester, find.text('Budi Santoso'));
    expect(find.text('Siti Rahmawati'), findsOneWidget);

    Future<void> search(String q) async {
      await tester.enterText(
          fieldLabeledHint('Cari nama, alamat, telepon, atau email'), q);
      await settle(tester, wait: const Duration(milliseconds: 600));
    }

    await search('griya asri');
    await pumpUntilGone(tester, find.text('Siti Rahmawati'));
    expect(find.text('Budi Santoso'), findsOneWidget);

    await search('siti.rahma@');
    await pumpUntilGone(tester, find.text('Budi Santoso'));
    expect(find.text('Siti Rahmawati'), findsOneWidget);

    await search('tidak ada orang ini');
    await pumpUntilFound(tester, find.text('Akun tidak ditemukan'));

    await tapOn(tester, find.byTooltip('Hapus pencarian'));
    await pumpUntilFound(tester, find.text('Budi Santoso'));
    expect(find.text('Siti Rahmawati'), findsOneWidget);
  });

  testWidgets('update an account from the "⋯" menu', (tester) async {
    await seedAccounts(tester, [sampleAccount]);
    await _openAccountTab(tester);
    await pumpUntilFound(tester, find.text('Siti Rahmawati'));

    await tapOn(tester, find.byTooltip('Opsi akun'));
    expect(find.text('Ubah akun'), findsOneWidget);
    await tapOn(tester, find.text('Ubah akun'));
    expect(find.byType(AccountUpdateScreen), findsOneWidget);

    // Fields are prefilled from the saved account.
    expect(find.text('Sidoarjo, 12 Mei 1998'), findsOneWidget);

    // Clearing a required field is rejected.
    await tester.enterText(fieldLabeled('Nama lengkap *'), '');
    await tapOn(tester, find.text('Simpan perubahan'));
    expect(find.text('Nama lengkap wajib diisi'), findsOneWidget);

    await tester.enterText(fieldLabeled('Nama lengkap *'), 'Siti Aminah');
    await tester.enterText(fieldLabeled('Jabatan'), 'Kepala Bagian');
    await tapOn(tester, find.text('Simpan perubahan'));

    expect(find.byType(AccountUpdateScreen), findsNothing);
    expect(find.text('Perubahan akun tersimpan'), findsOneWidget);
    await pumpUntilFound(tester, find.text('Siti Aminah'));
    expect(find.text('Siti Rahmawati'), findsNothing);
    final row = (await queryTable(tester, 'accounts')).single;
    expect(row['name'], 'Siti Aminah');
    expect(row['position'], 'Kepala Bagian');
    expect(row['telephone'], sampleAccount['telephone']);
  });

  testWidgets('tapping a row opens it for editing', (tester) async {
    await seedAccounts(tester, [sampleAccount]);
    await _openAccountTab(tester);
    await pumpUntilFound(tester, find.text('Siti Rahmawati'));
    await tapOn(tester, find.text('Siti Rahmawati'));
    expect(find.byType(AccountUpdateScreen), findsOneWidget);
  });

  testWidgets('delete an account from the "⋯" menu, with cancel first',
      (tester) async {
    await seedAccounts(tester, [sampleAccount]);
    await _openAccountTab(tester);
    await pumpUntilFound(tester, find.text('Siti Rahmawati'));

    await tapOn(tester, find.byTooltip('Opsi akun'));
    await tapOn(tester, find.text('Hapus akun'));
    expect(find.text('Hapus akun ini?'), findsOneWidget);
    await tapOn(tester, find.text('Batal'));
    expect(await queryTable(tester, 'accounts'), hasLength(1));

    await tapOn(tester, find.byTooltip('Opsi akun'));
    await tapOn(tester, find.text('Hapus akun'));
    // The confirm button of the second sheet.
    await tapOn(tester, find.text('Hapus akun').last);
    await pumpUntilFound(tester, find.text('Belum ada akun surat'));
    expect(find.text('Akun dihapus'), findsOneWidget);
    expect(await queryTable(tester, 'accounts'), isEmpty);
  });

  testWidgets('free users stop at 4 accounts', (tester) async {
    await seedAccounts(tester, [
      for (var i = 1; i <= 4; i++) {...sampleAccount, 'name': 'Akun $i'},
    ]);
    await _openAccountTab(tester);
    await pumpUntilFound(tester, find.text('Akun 4'));

    await tapOn(tester, find.text('Tambah akun'));
    expect(premiumGateSheet, findsOneWidget);
    expect(find.byType(AccountCreateScreen), findsNothing);
  });

  testWidgets('a free user with 3 accounts can still add one', (tester) async {
    await seedAccounts(tester, [
      for (var i = 1; i <= 3; i++) {...sampleAccount, 'name': 'Akun $i'},
    ]);
    await _openAccountTab(tester);
    await pumpUntilFound(tester, find.text('Akun 3'));
    await tapOn(tester, find.text('Tambah akun'));
    expect(premiumGateSheet, findsNothing);
    expect(find.byType(AccountCreateScreen), findsOneWidget);
  });

  testWidgets('premium users have no account limit', (tester) async {
    await resetState(prefs: {'onboarding_done': true}, premium: true);
    await seedAccounts(tester, [
      for (var i = 1; i <= 4; i++) {...sampleAccount, 'name': 'Akun $i'},
    ]);
    await _openAccountTab(tester);
    await pumpUntilFound(tester, find.text('Akun 4'));

    await tapOn(tester, find.text('Tambah akun'));
    expect(premiumGateSheet, findsNothing);
    await fillAndSaveAccountForm(tester, name: 'Akun 5');
    await pumpUntilFound(tester, find.text('Akun 5'));
    expect(await queryTable(tester, 'accounts'), hasLength(5));
  });
}
