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
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(kGutter, 12, kGutter, 0),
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
    return Padding(
      padding: const EdgeInsets.only(right: 6),
      child: Semantics(
        button: true,
        selected: selected,
        child: Material(
          color: selected ? kPrimary : kCardWhite,
          borderRadius: BorderRadius.circular(kRadiusFull),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Container(
              constraints: const BoxConstraints(minHeight: 36),
              padding: const EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment.center,
              child: Text(
                label,
                maxLines: 1,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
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
