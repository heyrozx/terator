import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/models/letter_variable.dart';
import 'package:terator/persentations/letters/screens/letter_choose_account_screen.dart';

/// Optional step before choosing an Akun Surat: fills the template's
/// variables. Empty fields (or "Lewati") keep the bold placeholders.
class LetterVariableFormScreen extends StatefulWidget {
  final String keyLetter;
  final String title;
  final List<LetterVariable> variables;

  const LetterVariableFormScreen({
    super.key,
    required this.keyLetter,
    required this.title,
    required this.variables,
  });

  @override
  State<LetterVariableFormScreen> createState() =>
      _LetterVariableFormScreenState();
}

class _LetterVariableFormScreenState extends State<LetterVariableFormScreen> {
  late final Map<String, TextEditingController> _controllers = {
    for (final v in widget.variables) v.key: TextEditingController(),
  };
  final Map<String, String> _choices = {};

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    super.dispose();
  }

  Map<String, String> get _values => {
        for (final v in widget.variables)
          v.key: v.type == LetterVariableType.choice
              ? (_choices[v.key] ?? '')
              : _controllers[v.key]!.text.trim(),
      }..removeWhere((_, value) => value.isEmpty);

  void _next({required bool skip}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LetterChooseAccountScreen(
          keyLetter: widget.keyLetter,
          title: widget.title,
          vars: skip ? const {} : _values,
        ),
      ),
    );
  }

  Future<void> _pickDate(LetterVariable v) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    final pattern = v.type == LetterVariableType.dateWithDay
        ? 'EEEE, d MMMM yyyy'
        : 'd MMMM yyyy';
    setState(() {
      _controllers[v.key]!.text = DateFormat(pattern, 'id_ID').format(picked);
    });
  }

  @override
  Widget build(BuildContext context) {
    final filled = _values.length;
    return Scaffold(
      backgroundColor: kSurface,
      appBar: AppTheme.modernAppBar(
        title: 'Isi data surat',
        showBack: true,
        context: context,
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(kGutter, 8, kGutter, 24),
        children: [
          Text(
            widget.title,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: kTitleLarge,
          ),
          const SizedBox(height: 6),
          const Text(
            'Semua isian opsional. Isian yang kosong tetap jadi teks tebal '
            'di surat dan bisa diubah di editor.',
            style: kBody,
          ),
          const SizedBox(height: kSectionGap),
          ...widget.variables.map(_buildField),
        ],
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          color: kCardWhite,
          border: Border(top: BorderSide(color: kBorder)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 12, kGutter, 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8, bottom: 8),
                  child: Text(
                    '$filled dari ${widget.variables.length} isian terisi',
                    style: kCaption.copyWith(
                        fontFeatures: const [FontFeature.tabularFigures()]),
                  ),
                ),
                Row(
                  children: [
                    TextButton(
                      onPressed: () => _next(skip: true),
                      style:
                          TextButton.styleFrom(foregroundColor: kTextSecondary),
                      child: const Text('Lewati'),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: AppTheme.primaryButton(
                        label: 'Lanjut pilih akun',
                        icon: LucideIcons.arrowRight,
                        onTap: () => _next(skip: false),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(LetterVariable v) {
    Widget field;
    switch (v.type) {
      case LetterVariableType.choice:
        field = DropdownButtonFormField<String>(
          initialValue: _choices[v.key],
          isExpanded: true,
          decoration: AppTheme.inputDecoration(
            label: v.label,
            prefixIcon: LucideIcons.listChecks,
          ),
          items: v.options
              .map((o) => DropdownMenuItem(value: o, child: Text(o)))
              .toList(),
          onChanged: (value) => setState(() {
            if (value == null) {
              _choices.remove(v.key);
            } else {
              _choices[v.key] = value;
            }
          }),
        );
        break;
      case LetterVariableType.date:
      case LetterVariableType.dateWithDay:
        field = TextFormField(
          controller: _controllers[v.key],
          readOnly: true,
          onTap: () => _pickDate(v),
          decoration: AppTheme.inputDecoration(
            label: v.label,
            hint: 'Pilih tanggal',
            prefixIcon: LucideIcons.calendar,
          ).copyWith(
            suffixIcon: _controllers[v.key]!.text.isEmpty
                ? null
                : IconButton(
                    tooltip: 'Hapus tanggal',
                    icon:
                        const Icon(LucideIcons.x, size: 18, color: kTextMuted),
                    onPressed: () =>
                        setState(() => _controllers[v.key]!.clear()),
                  ),
          ),
        );
        break;
      case LetterVariableType.currency:
        field = TextFormField(
          controller: _controllers[v.key],
          keyboardType: TextInputType.number,
          inputFormatters: [_ThousandsFormatter()],
          onChanged: (_) => setState(() {}),
          decoration: AppTheme.inputDecoration(
            label: v.label,
            hint: v.hint ?? 'Contoh: 1.500.000',
          ).copyWith(
            prefixText: 'Rp ',
            helperText: 'Ketik angka saja, titik ribuan otomatis',
          ),
        );
        break;
      case LetterVariableType.number:
        field = TextFormField(
          controller: _controllers[v.key],
          keyboardType: TextInputType.number,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          onChanged: (_) => setState(() {}),
          decoration: AppTheme.inputDecoration(
            label: v.label,
            hint: v.hint,
          ),
        );
        break;
      case LetterVariableType.multiline:
      case LetterVariableType.text:
        final multiline = v.type == LetterVariableType.multiline;
        field = TextFormField(
          controller: _controllers[v.key],
          minLines: 1,
          maxLines: multiline ? 4 : 1,
          keyboardType:
              multiline ? TextInputType.multiline : TextInputType.text,
          textCapitalization: TextCapitalization.sentences,
          onChanged: (_) => setState(() {}),
          decoration: AppTheme.inputDecoration(
            label: v.label,
            hint: v.hint,
          ),
        );
        break;
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: field,
    );
  }
}

/// Formats digits as Indonesian thousands ("1500000" to "1.500.000").
class _ThousandsFormatter extends TextInputFormatter {
  final NumberFormat _format = NumberFormat.decimalPattern('id_ID');

  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (digits.isEmpty) return const TextEditingValue();
    if (digits.length > 15) return oldValue;
    final text = _format.format(int.parse(digits));
    return TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
  }
}
