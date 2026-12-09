import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/data/kop_surat_designs.dart';
import 'package:terator/models/kop_surat_model.dart';
import 'package:terator/persentations/kop_surat/widgets/kop_design_preview.dart';
import 'package:terator/repositories/kop_surat_repository.dart';
import 'package:terator/utils/custom_snackbar.dart';

/// Picks the default kop design. Previews use [kop] (including unsaved edits
/// from `KopSuratScreen`); only the chosen design id is persisted here.
/// Pops with the selected design id.
class KopDesignScreen extends StatefulWidget {
  final KopSuratModel kop;
  const KopDesignScreen({super.key, required this.kop});

  @override
  State<KopDesignScreen> createState() => _KopDesignScreenState();
}

class _KopDesignScreenState extends State<KopDesignScreen> {
  final KopSuratRepository _kopRepo = KopSuratRepository();
  late String _designId = KopSuratDesigns.byId(widget.kop.designId).id;

  Future<void> _save() async {
    final saved = await _kopRepo.get();
    await _kopRepo.save(saved.copyWith(designId: _designId));
    if (!mounted) return;
    CustomSnackbar.show(context,
        type: SnackbarType.success, message: 'Desain kop surat tersimpan');
    Navigator.pop(context, _designId);
  }

  @override
  Widget build(BuildContext context) {
    final designs = KopSuratDesigns.all;
    return Scaffold(
      backgroundColor: kSurface,
      appBar: AppTheme.modernAppBar(
        title: 'Desain kop surat',
        showBack: true,
        context: context,
      ),
      body: ListView(
        // The tint of the selected option reaches past the paper, so the list
        // is inset less than the gutter and the paper lines up with the text.
        padding: const EdgeInsets.fromLTRB(kGutter - 12, 8, kGutter - 12, 24),
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              'Pilih desain yang dipakai sebagai default. Kotak abu-abu '
              'menunjukkan posisi logo yang belum diunggah.',
              style: kBody,
            ),
          ),
          const SizedBox(height: 8),
          for (final design in designs) _buildOption(design),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: kSurface,
          border: Border(top: BorderSide(color: kBorder)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(kGutter, 12, kGutter, 12),
            child: AppTheme.primaryButton(
              label: 'Simpan desain',
              onTap: _save,
            ),
          ),
        ),
      ),
    );
  }

  /// A design as a sheet of paper with its name below. The selected one sits
  /// on a brand tint and carries a check; there is no outline.
  Widget _buildOption(KopSuratDesign design) {
    final bool selected = _designId == design.id;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? kPrimarySoft : Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadiusLg),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => setState(() => _designId = design.id),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
              child: Column(
                children: [
                  KopPaper(
                    child: KopDesignPreview(
                      kop: widget.kop,
                      designId: design.id,
                      showBothLogos: true,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              design.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: kLabel,
                            ),
                            const SizedBox(height: 2),
                            Text(design.description, style: kCaption),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Fixed slot so names don't shift when the check moves.
                      SizedBox(
                        width: 22,
                        child: selected
                            ? const Icon(LucideIcons.circleCheck,
                                color: kPrimary, size: 22)
                            : null,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
