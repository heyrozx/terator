import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/data/kop_surat_designs.dart';
import 'package:terator/models/kop_surat_model.dart';
import 'package:terator/persentations/kop_surat/screens/kop_design_screen.dart';
import 'package:terator/persentations/kop_surat/widgets/kop_design_preview.dart';
import 'package:terator/persentations/subscription/cubit/subscription_cubit.dart';
import 'package:terator/persentations/subscription/widgets/premium_gate.dart';
import 'package:terator/repositories/kop_surat_repository.dart';
import 'package:terator/utils/custom_snackbar.dart';

class KopSuratScreen extends StatefulWidget {
  const KopSuratScreen({super.key});

  @override
  State<KopSuratScreen> createState() => _KopSuratScreenState();
}

class _KopSuratScreenState extends State<KopSuratScreen> {
  final KopSuratRepository _kopRepo = KopSuratRepository();

  final _nameController = TextEditingController();
  final _subtitleController = TextEditingController();
  final _addressController = TextEditingController();
  final _telephoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _websiteController = TextEditingController();

  KopSuratModel _kop = const KopSuratModel();
  String? _savedLogoPath;
  String? _savedSecondaryLogoPath;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final kop = await _kopRepo.get();
    _nameController.text = kop.institutionName;
    _subtitleController.text = kop.subtitle;
    _addressController.text = kop.address;
    _telephoneController.text = kop.telephone;
    _emailController.text = kop.email;
    _websiteController.text = kop.website;
    if (!mounted) return;
    setState(() {
      _kop = kop;
      _savedLogoPath = kop.logoPath;
      _savedSecondaryLogoPath = kop.secondaryLogoPath;
      _isLoading = false;
    });
  }

  @override
  void dispose() {
    // Leaving without saving: clean up logos picked in this session.
    if (_kop.logoPath != null && _kop.logoPath != _savedLogoPath) {
      _kopRepo.deleteLogo(_kop.logoPath);
    }
    if (_kop.secondaryLogoPath != null &&
        _kop.secondaryLogoPath != _savedSecondaryLogoPath) {
      _kopRepo.deleteLogo(_kop.secondaryLogoPath);
    }
    _nameController.dispose();
    _subtitleController.dispose();
    _addressController.dispose();
    _telephoneController.dispose();
    _emailController.dispose();
    _websiteController.dispose();
    super.dispose();
  }

  KopSuratModel get _currentKop => _kop.copyWith(
        institutionName: _nameController.text.trim(),
        subtitle: _subtitleController.text.trim(),
        address: _addressController.text.trim(),
        telephone: _telephoneController.text.trim(),
        email: _emailController.text.trim(),
        website: _websiteController.text.trim(),
      );

  Future<void> _pickLogo({bool secondary = false}) async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 600,
      maxHeight: 600,
    );
    if (picked == null) return;
    final storedPath = await _kopRepo.storeLogo(picked.path);
    final current = secondary ? _kop.secondaryLogoPath : _kop.logoPath;
    final saved = secondary ? _savedSecondaryLogoPath : _savedLogoPath;
    // Drop an unsaved logo picked earlier in this session.
    if (current != null && current != saved) {
      await _kopRepo.deleteLogo(current);
    }
    setState(() => _kop = secondary
        ? _kop.copyWith(secondaryLogoPath: storedPath)
        : _kop.copyWith(logoPath: storedPath));
  }

  Future<void> _save() async {
    final kop = _currentKop;
    if (!kop.isConfigured) {
      CustomSnackbar.show(context,
          type: SnackbarType.warning,
          message: 'Isi minimal logo atau nama instansi');
      return;
    }
    await _kopRepo.save(kop);
    if (_savedLogoPath != null && _savedLogoPath != kop.logoPath) {
      await _kopRepo.deleteLogo(_savedLogoPath);
    }
    if (_savedSecondaryLogoPath != null &&
        _savedSecondaryLogoPath != kop.secondaryLogoPath) {
      await _kopRepo.deleteLogo(_savedSecondaryLogoPath);
    }
    _savedLogoPath = kop.logoPath;
    _savedSecondaryLogoPath = kop.secondaryLogoPath;
    if (!mounted) return;
    // Non-premium users may set up the kop to try it out, but it is only
    // applied to letters once they upgrade.
    final isPremium = context.read<SubscriptionCubit>().state.isPremium;
    CustomSnackbar.show(context,
        type: isPremium ? SnackbarType.success : SnackbarType.warning,
        message: isPremium
            ? 'Kop surat tersimpan'
            : 'Kop surat tersimpan. Berlangganan Premium untuk memakainya '
                'di surat');
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSurface,
      appBar: AppTheme.modernAppBar(
        title: 'Kop surat',
        showBack: true,
        context: context,
      ),
      body: _isLoading
          ? const _KopSuratSkeleton()
          : ListView(
              padding: const EdgeInsets.only(top: 8, bottom: 24),
              children: [
                _buildPremiumNotice(),
                const Padding(
                  padding: kPaddingPage,
                  child: Text(
                    'Setelah disimpan, aktifkan "Gunakan kop surat" di halaman '
                    'detail surat. Semua surat yang diaktifkan memakai kop ini.',
                    style: kBody,
                  ),
                ),
                _sectionHeader(
                  'Logo',
                  'Gunakan gambar persegi dengan latar transparan atau putih',
                ),
                CardGroup(children: [
                  _buildLogoRow(
                    path: _kop.logoPath,
                    title: 'Logo utama',
                    onPick: () => _pickLogo(),
                    onRemove: () =>
                        setState(() => _kop = _kop.copyWith(clearLogo: true)),
                  ),
                  const RowDivider(indent: kGutter + _logoSize + 16),
                  _buildLogoRow(
                    path: _kop.secondaryLogoPath,
                    title: 'Logo kedua (opsional)',
                    onPick: () => _pickLogo(secondary: true),
                    onRemove: () => setState(
                        () => _kop = _kop.copyWith(clearSecondaryLogo: true)),
                  ),
                ]),
                _sectionHeader(
                  'Identitas instansi',
                  'Teks yang tampil di kop surat',
                ),
                Padding(
                  padding: kPaddingPage,
                  child: Column(children: _buildFields()),
                ),
                _sectionHeader(
                  'Desain',
                  'Desain default untuk semua surat yang memakai kop',
                ),
                _buildDesign(),
              ],
            ),
      bottomNavigationBar: _isLoading
          ? null
          : Container(
              decoration: const BoxDecoration(
                color: kCardWhite,
                border: Border(top: BorderSide(color: kBorder)),
              ),
              child: SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(kGutter, 12, kGutter, 12),
                  child: AppTheme.primaryButton(
                    label: 'Simpan kop surat',
                    onTap: _save,
                  ),
                ),
              ),
            ),
    );
  }

  static const double _logoSize = 52;

  /// Fluent group header above a card, with a one-line hint.
  Widget _sectionHeader(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(kGutter + 4, kSectionGap, kGutter, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: kOverline),
          const SizedBox(height: 2),
          Text(subtitle, style: kCaption),
        ],
      ),
    );
  }

  /// Shown to non-premium users: they can explore and save the kop, but it
  /// is only applied to letters with Premium.
  Widget _buildPremiumNotice() {
    return BlocBuilder<SubscriptionCubit, SubscriptionState>(
      builder: (context, state) {
        if (state.isPremium) return const SizedBox.shrink();
        return Container(
          margin: const EdgeInsets.fromLTRB(kGutter, 0, kGutter, 16),
          padding: const EdgeInsets.fromLTRB(14, 12, 6, 2),
          decoration: BoxDecoration(
            color: kPremiumSoft,
            borderRadius: BorderRadius.circular(kRadiusLg),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PremiumBadge(),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.only(right: 8),
                child: Text(
                  'Anda bisa mengatur kop surat sekarang. Kop baru dipakai di '
                  'surat setelah berlangganan Premium.',
                  style: TextStyle(
                      fontSize: 13.5, color: kPremiumText, height: 1.45),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => PremiumGate.show(context),
                  style: TextButton.styleFrom(foregroundColor: kPremiumText),
                  child: const Text(
                    'Lihat Premium',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLogoRow({
    required String? path,
    required String title,
    required VoidCallback onPick,
    required VoidCallback onRemove,
  }) {
    final logo = KopSuratRepository.logoImage(path);
    return Semantics(
      button: true,
      label: logo != null ? 'Ganti $title' : 'Pilih $title',
      child: PlainRow(
        onTap: onPick,
        leading: Container(
          width: _logoSize,
          height: _logoSize,
          // White marks the bounds of a logo the way it will sit on paper.
          decoration: BoxDecoration(
            color: logo != null ? kCardWhite : kSurfaceVariant,
            borderRadius: BorderRadius.circular(kRadiusSm),
          ),
          clipBehavior: Clip.antiAlias,
          child: logo != null
              ? Image(image: logo, fit: BoxFit.contain, gaplessPlayback: true)
              : const Icon(LucideIcons.imagePlus,
                  color: kTextSecondary, size: 20),
        ),
        title: title,
        subtitle:
            logo != null ? 'Ketuk untuk mengganti' : 'Ketuk untuk memilih',
        trailing: logo != null
            ? TextButton(
                onPressed: onRemove,
                style: TextButton.styleFrom(foregroundColor: kError),
                child: const Text('Hapus'),
              )
            : null,
      ),
    );
  }

  List<Widget> _buildFields() {
    return [
      _field(_nameController, 'Nama instansi', 'Contoh: PT Maju Bersama',
          LucideIcons.building2),
      _field(_subtitleController, 'Sub-judul atau tagline (opsional)',
          'Contoh: Divisi Sumber Daya Manusia', LucideIcons.type),
      _field(_addressController, 'Alamat',
          'Contoh: Jl. Merdeka No. 17, Jakarta', LucideIcons.mapPin,
          maxLines: 2),
      _field(_telephoneController, 'No. telepon', 'Contoh: (021) 1234567',
          LucideIcons.phone,
          keyboardType: TextInputType.phone),
      _field(_emailController, 'Email', 'Contoh: info@majubersama.co.id',
          LucideIcons.mail,
          keyboardType: TextInputType.emailAddress),
      _field(_websiteController, 'Website', 'Contoh: www.majubersama.co.id',
          LucideIcons.globe,
          keyboardType: TextInputType.url, last: true),
    ];
  }

  Widget _field(TextEditingController controller, String label, String hint,
      IconData icon,
      {int maxLines = 1, TextInputType? keyboardType, bool last = false}) {
    return Padding(
      padding: EdgeInsets.only(bottom: last ? 0 : kGap + 2),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        keyboardType: keyboardType,
        onChanged: (_) => setState(() {}),
        decoration: AppTheme.inputDecoration(
          label: label,
          hint: hint,
          prefixIcon: icon,
        ),
      ),
    );
  }

  Future<void> _chooseDesign() async {
    final designId = await Navigator.push<String>(
      context,
      MaterialPageRoute(builder: (_) => KopDesignScreen(kop: _currentKop)),
    );
    if (designId != null && mounted) {
      setState(() => _kop = _kop.copyWith(designId: designId));
    }
  }

  /// The current default design on paper, with a row that opens
  /// [KopDesignScreen].
  Widget _buildDesign() {
    final design = KopSuratDesigns.byId(_kop.designId);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(kGutter, 4, kGutter, 4),
          child: GestureDetector(
            onTap: _chooseDesign,
            child: KopPaper(
              child: KopDesignPreview(kop: _currentKop, designId: design.id),
            ),
          ),
        ),
        const SizedBox(height: 12),
        CardGroup(children: [
          PlainRow(
            leading: const Icon(LucideIcons.layoutTemplate,
                size: 20, color: kPrimary),
            title: design.name,
            subtitle: 'Ketuk untuk memilih desain lain',
            trailing: const RowChevron(),
            onTap: _chooseDesign,
          ),
        ]),
      ],
    );
  }
}

/// Mirrors the form layout while the saved kop is read from storage.
class _KopSuratSkeleton extends StatelessWidget {
  const _KopSuratSkeleton();

  @override
  Widget build(BuildContext context) {
    Widget logoRow() => const Padding(
          padding: EdgeInsets.symmetric(vertical: 13),
          child: Row(
            children: [
              SkeletonBox(width: 52, height: 52),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SkeletonBox(width: 120, height: 14),
                    SizedBox(height: 6),
                    SkeletonBox(width: 90, height: 12),
                  ],
                ),
              ),
            ],
          ),
        );
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(kGutter, 8, kGutter, 24),
      children: [
        const SkeletonBox(height: 14),
        const SizedBox(height: 6),
        const SkeletonBox(width: 220, height: 14),
        const SizedBox(height: kSectionGap + 4),
        const SkeletonBox(width: 80, height: 18),
        const SizedBox(height: kGap),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: kGutter),
          decoration: AppTheme.cardDecoration(),
          child: Column(
            children: [
              logoRow(),
              const Divider(height: 1, thickness: 1, color: kBorder),
              logoRow(),
            ],
          ),
        ),
        const SizedBox(height: kSectionGap),
        const SkeletonBox(width: 160, height: 18),
        const SizedBox(height: kGap),
        for (var i = 0; i < 3; i++) ...[
          const SkeletonBox(height: 52, radius: kRadiusMd),
          const SizedBox(height: kGap + 2),
        ],
      ],
    );
  }
}
