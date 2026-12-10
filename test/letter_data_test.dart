import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:terator/data/letter_categories.dart';
import 'package:terator/data/letter_data.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/models/letter_variable.dart';

import 'support/released_letter_keys.dart';

final _fullAccount = AccountModel(
  id: 1,
  name: 'Siti Rahmawati',
  parentName: 'Ahmad Santoso',
  placeAndDateOfBirth: 'Sidoarjo, 12 Mei 1998',
  gender: 'Perempuan',
  religion: 'Islam',
  lastEducation: 'S1 Manajemen',
  educationNumber: '20240001',
  educationClass: 'XII IPA 1',
  educationInstitution: 'SMA Negeri 1 Sidoarjo',
  educationFaculty: 'Ekonomi',
  educationStudyProgram: 'Manajemen',
  educationAddress: 'Jl. Pendidikan No. 10, Sidoarjo',
  heightOrWeight: '160 cm/50 kg',
  telephone: '0812-3456-7890',
  email: 'siti.rahma@gmail.com',
  maritalStatus: 'Belum menikah',
  position: 'Staf Administrasi',
  address: 'Jl. Kenanga No. 5, Sidoarjo',
  signatureImage: 'iVBORw0KGgo=',
  letterCityWritten: 'Sidoarjo',
);

/// A plausible value for every declared variable of a template.
Map<String, String> _filledVars(List<LetterVariable> variables) => {
      for (final v in variables)
        v.key: switch (v.type) {
          LetterVariableType.choice => v.options.first,
          LetterVariableType.date => '9 Desember 2026',
          LetterVariableType.dateWithDay => 'Rabu, 9 Desember 2026',
          LetterVariableType.number => '3',
          LetterVariableType.currency => '1.500.000',
          LetterVariableType.multiline => 'Baris satu\nBaris dua',
          LetterVariableType.text => 'Isian ${v.key}',
        },
    };

Future<void> main() async {
  // The registry renders every template (dates in id_ID) as it is built, and
  // the per-key tests below are generated from it.
  await initializeDateFormatting('id_ID', null);

  final categories = LetterData.listLetters();
  final listedKeys = [
    for (final c in categories)
      for (final l in c['letters'] as List) l['key'] as String,
  ];
  final registry = letterDataMap(null);
  final registryKeys = registry.map((e) => e['key'] as String).toList();

  test('every key in listLetters() is unique', () {
    final seen = <String>{};
    final duplicates = listedKeys.where((k) => !seen.add(k)).toList();
    expect(duplicates, isEmpty);
  });

  test('letterDataMap has unique keys', () {
    final seen = <String>{};
    final duplicates = registryKeys.where((k) => !seen.add(k)).toList();
    expect(duplicates, isEmpty);
  });

  test('every listed template has a letterDataMap entry and vice versa', () {
    expect(listedKeys.toSet().difference(registryKeys.toSet()), isEmpty,
        reason: 'listed in listLetters() but missing from letterDataMap');
    expect(registryKeys.toSet().difference(listedKeys.toSet()), isEmpty,
        reason: 'in letterDataMap but not reachable from any category');
  });

  test('no template is listed twice or registered twice', () {
    expect(listedKeys.length, listedKeys.toSet().length);
    expect(registryKeys.length, registryKeys.toSet().length);
  });

  test('every listed template has a short description', () {
    for (final key in listedKeys) {
      final description = LetterData.description(key);
      expect(description, isNotNull, reason: '$key has no description');
      expect(description!.trim(), isNotEmpty,
          reason: '$key has no description');
      expect(description.length, lessThanOrEqualTo(200),
          reason: '$key description is too long');
    }
  });

  test('every listed template has a title, matching its registry entry', () {
    for (final c in categories) {
      for (final l in c['letters'] as List) {
        final title = l['title'] as String?;
        expect(title, isNotNull, reason: '${l['key']} has no title');
        expect(title!.trim(), isNotEmpty, reason: '${l['key']} has no title');
        final entry = registry.firstWhere((e) => e['key'] == l['key']);
        expect(entry['title'], title, reason: '${l['key']} title differs');
      }
    }
  });

  test('every category has a title and at least one template', () {
    expect(categories, isNotEmpty);
    for (final c in categories) {
      expect((c['title'] as String).trim(), isNotEmpty);
      expect(c['letters'] as List, isNotEmpty,
          reason: 'category "${c['title']}" has no templates');
    }
  });

  test('Beranda categories point at every category exactly once', () {
    final indexes = letterCategories.map((c) => c['index'] as int).toList();
    expect(indexes.toSet().length, indexes.length);
    expect(indexes.toSet(), {for (var i = 0; i < categories.length; i++) i});
  });

  test('every premiumLetterMap key exists in the registry', () {
    expect(
        premiumLetterMap.keys.toSet().difference(listedKeys.toSet()), isEmpty);
    expect(premiumLetterMap.values, everyElement(isTrue));
  });

  test('every category keeps at least one free template', () {
    for (final c in categories) {
      final free = (c['letters'] as List)
          .where((l) => premiumLetterMap[l['key']] != true);
      expect(free, isNotEmpty, reason: '"${c['title']}" is all premium');
    }
  });

  test('templates shipped in the last release still exist', () {
    expect(releasedLetterKeys.toSet().difference(listedKeys.toSet()), isEmpty,
        reason: 'saved bookmarks / kop switches would point at nothing');
  });

  group('LetterData.html', () {
    for (final key in listedKeys) {
      test(key, () {
        final noAccount = LetterData.html(key);
        expect(noAccount.trim(), isNotEmpty);

        final full = LetterData.html(key, account: _fullAccount);
        expect(full.trim(), isNotEmpty);
        expect(full, contains(_fullAccount.name),
            reason: 'account name is not filled in');
        expect(full, isNot(contains('null')),
            reason: 'a null value leaked into the letter');

        final variables = LetterData.variables(key);
        final vars = _filledVars(variables);
        final filled = LetterData.html(key,
            account: _fullAccount,
            vars: vars,
            image: "<img src='data:image/png;base64,"
                "${_fullAccount.signatureImage}'>");
        expect(filled.trim(), isNotEmpty);
        expect(filled, isNot(contains('null')));
        // That each variable is rendered (when the account does not already
        // supply the value) is checked in letter_variable_test.dart.
      });
    }
  });

  test('unknown key renders nothing and declares no variables', () {
    expect(LetterData.html('tidak_ada'), '');
    expect(LetterData.variables('tidak_ada'), isEmpty);
  });
}
