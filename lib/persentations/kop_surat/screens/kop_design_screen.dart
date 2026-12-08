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
    return Scaffold(
      backgroundColor: kSurface,
      appBar: AppTheme.modernAppBar(
        title: 'Desain kop surat',
        showBack: true,
        context: context,
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
        children: [
          const Text(
            'Pilih desain yang dipakai sebagai default. Kotak abu-abu '
            'menunjukkan posisi logo yang belum diunggah.',
            style: kBody,
          ),
          const SizedBox(height: 16),
          ...KopSuratDesigns.all.map(_buildDesignCard),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
          decoration: const BoxDecoration(
            color: kCardWhite,
            border: Border(top: BorderSide(color: kBorder)),
          ),
          child: AppTheme.primaryButton(
            label: 'Simpan desain',
            icon: LucideIcons.check,
            onTap: _save,
          ),
        ),
      ),
    );
  }

  Widget _buildDesignCard(KopSuratDesign design) {
    final bool selected = _designId == design.id;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Semantics(
        selected: selected,
        button: true,
        child: Material(
          color: selected ? kPrimarySoft : kCardWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadiusMd),
            side: BorderSide(
              color: selected ? kPrimary : kBorder,
              width: selected ? 1.5 : 1,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => setState(() => _designId = design.id),
            child: Column(
              children: [
                // The preview stays on white so it reads as the letter paper.
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: kCardWhite,
                    borderRadius: BorderRadius.circular(kRadiusPaper),
                    border: Border.all(color: kBorder),
                  ),
                  child: KopDesignPreview(
                    kop: widget.kop,
                    designId: design.id,
                    showBothLogos: true,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              design.name,
                              style: kLabel.copyWith(
                                  color: selected ? kPrimaryDark : kInk),
                            ),
                            const SizedBox(height: 2),
                            Text(design.description, style: kCaption),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      Icon(
                        selected ? LucideIcons.circleCheck : LucideIcons.circle,
                        color: selected ? kPrimary : kTextMuted,
                        size: 22,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
