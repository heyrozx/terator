import 'dart:async';

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/styles.dart';

/// Search box used at the top of list screens (File Saya, Akun Surat,
/// Surat Tersimpan).
/// [onSearch] fires 300ms after the user stops typing, and right away when
/// the text is cleared.
class SearchField extends StatefulWidget {
  final String hint;
  final ValueChanged<String> onSearch;
  final EdgeInsets padding;

  const SearchField({
    super.key,
    required this.hint,
    required this.onSearch,
    this.padding = const EdgeInsets.fromLTRB(kGutter, 12, kGutter, 0),
  });

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  final TextEditingController _controller = TextEditingController();
  Timer? _debounce;

  void _onChanged(String value) {
    setState(() {}); // toggles the clear button
    _debounce?.cancel();
    _debounce =
        Timer(const Duration(milliseconds: 300), () => widget.onSearch(value));
  }

  void _clear() {
    _debounce?.cancel();
    _controller.clear();
    setState(() {});
    widget.onSearch('');
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const border = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(kRadiusMd)),
      borderSide: BorderSide.none,
    );
    return Padding(
      padding: widget.padding,
      child: TextField(
        controller: _controller,
        onChanged: _onChanged,
        textInputAction: TextInputAction.search,
        style: const TextStyle(fontSize: 14, color: kInk),
        decoration: InputDecoration(
          hintText: widget.hint,
          hintStyle: const TextStyle(color: kTextMuted, fontSize: 14),
          prefixIcon:
              const Icon(LucideIcons.search, color: kTextMuted, size: 20),
          suffixIcon: _controller.text.isEmpty
              ? null
              : IconButton(
                  tooltip: 'Hapus pencarian',
                  icon: const Icon(LucideIcons.x, color: kTextMuted, size: 20),
                  onPressed: _clear,
                ),
          filled: true,
          fillColor: kCardWhite,
          isDense: true,
          constraints: const BoxConstraints(minHeight: 48),
          contentPadding: const EdgeInsets.symmetric(vertical: 14),
          border: border,
          enabledBorder: border,
          // Fluent focus cue: brand underline, not an outline.
          focusedBorder: const UnderlineInputBorder(
            borderRadius:
                BorderRadius.vertical(top: Radius.circular(kRadiusMd)),
            borderSide: BorderSide(color: kPrimary, width: 2),
          ),
        ),
      ),
    );
  }
}
