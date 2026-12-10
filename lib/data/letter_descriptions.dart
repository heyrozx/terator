import 'package:terator/data/letter_descriptions/bisnis.dart';
import 'package:terator/data/letter_descriptions/desa.dart';
import 'package:terator/data/letter_descriptions/kesehatan.dart';
import 'package:terator/data/letter_descriptions/keuangan.dart';
import 'package:terator/data/letter_descriptions/pekerjaan.dart';
import 'package:terator/data/letter_descriptions/pribadi.dart';
import 'package:terator/data/letter_descriptions/sekolah.dart';
import 'package:terator/data/letter_descriptions/umum.dart';

/// Short description per letter key: what the letter is and when it is used.
/// Shown when the title on the template detail screen is tapped.
const Map<String, String> letterDescriptions = {
  ...sekolahLetterDescriptions,
  ...pekerjaanLetterDescriptions,
  ...desaLetterDescriptions,
  ...bisnisLetterDescriptions,
  ...umumLetterDescriptions,
  ...pribadiLetterDescriptions,
  ...keuanganLetterDescriptions,
  ...kesehatanLetterDescriptions,
};
