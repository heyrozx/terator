import 'package:flutter/material.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/data/letter_categories.dart';

/// Horizontal "Semua" + letter-category filter chips used on list screens
/// (File Saya, Surat Tersimpan). [selectedIndex] is an index into
/// `LetterData.listLetters()`, or null for "Semua".
class CategoryChips extends StatelessWidget {
  final int? selectedIndex;
  final ValueChanged<int?> onSelected;

  const CategoryChips({
    super.key,
    required this.selectedIndex,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
        children: [
          _chip(
            label: 'Semua',
            selected: selectedIndex == null,
            onTap: () => onSelected(null),
          ),
          for (final cat in letterCategories)
            _chip(
              label: cat['label'],
              selected: selectedIndex == cat['index'],
              onTap: () => onSelected(cat['index']),
            ),
        ],
      ),
    );
  }

  Widget _chip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(kRadiusSm),
      side: BorderSide(color: selected ? kInk : kBorder),
    );
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: selected ? kInk : kCardWhite,
          shape: shape,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Container(
              constraints: const BoxConstraints(minHeight: 40),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.center,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: selected ? Colors.white : kInk,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
