import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

/// Letter categories as shown on Beranda (and the onboarding stepper), in
/// display order. `index` points into `LetterData.listLetters()`.
const List<Map<String, dynamic>> letterCategories = [
  {
    'index': 0,
    'label': 'Sekolah',
    'icon': LucideIcons.graduationCap,
    'asset': 'assets/icons/school.png',
  },
  {
    'index': 1,
    'label': 'Pekerjaan',
    'icon': LucideIcons.briefcase,
    'asset': 'assets/icons/work.png',
  },
  {
    'index': 2,
    'label': 'Desa',
    'icon': LucideIcons.landmark,
    'asset': 'assets/icons/village.png',
  },
  {
    'index': 3,
    'label': 'Bisnis',
    'icon': LucideIcons.store,
    'asset': 'assets/icons/business.png',
  },
  {
    'index': 4,
    'label': 'Umum',
    'icon': LucideIcons.fileText,
    'asset': 'assets/icons/common.png',
  },
  {
    'index': 6,
    'label': 'Keuangan',
    'icon': LucideIcons.wallet,
    'asset': 'assets/icons/keuangan.png',
  },
  {
    'index': 5,
    'label': 'Pribadi',
    'icon': LucideIcons.user,
    'asset': 'assets/icons/pribadi.png',
  },
  {
    'index': 7,
    'label': 'Kesehatan',
    'icon': LucideIcons.heartPulse,
    'asset': 'assets/icons/kesehatan.png',
  },
];
