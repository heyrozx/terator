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
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              children: [
                _buildPremiumNotice(),
                const Text(
                  'Setelah disimpan, aktifkan "Gunakan kop surat" di halaman '
                  'detail surat. Semua surat yang diaktifkan memakai kop ini.',
                  style: kBody,
                ),
                const SizedBox(height: 28),
                AppTheme.sectionHeader(
                  title: 'Logo',
                  subtitle:
                      'Gunakan gambar persegi dengan latar transparan atau putih',
                ),
                _buildLogoPicker(
                  path: _kop.logoPath,
                  title: 'Logo utama',
                  onPick: () => _pickLogo(),
                  onRemove: () =>
                      setState(() => _kop = _kop.copyWith(clearLogo: true)),
                ),
                const SizedBox(height: 12),
                _buildLogoPicker(
                  path: _kop.secondaryLogoPath,
                  title: 'Logo kedua (opsional)',
                  onPick: () => _pickLogo(secondary: true),
                  onRemove: () => setState(
                      () => _kop = _kop.copyWith(clearSecondaryLogo: true)),
                ),
                const SizedBox(height: 28),
                AppTheme.sectionHeader(
                  title: 'Identitas instansi',
                  subtitle: 'Teks yang tampil di kop surat',
                ),
                ..._buildFields(),
                const SizedBox(height: 28),
                AppTheme.sectionHeader(
                  title: 'Desain',
                  subtitle: 'Desain default untuk semua surat yang memakai kop',
                ),
                _buildDesignTile(),
              ],
            ),
      bottomNavigationBar: _isLoading
          ? null
          : SafeArea(
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                decoration: const BoxDecoration(
                  color: kCardWhite,
                  border: Border(top: BorderSide(color: kBorder)),
                ),
                child: AppTheme.primaryButton(
                  label: 'Simpan kop surat',
                  icon: LucideIcons.save,
                  onTap: _save,
                ),
              ),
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
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.fromLTRB(16, 14, 8, 6),
          decoration: BoxDecoration(
            color: kPremiumSoft,
            borderRadius: BorderRadius.circular(kRadiusMd),
            border: Border.all(color: kPremium.withValues(alpha: 0.45)),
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
                      fontSize: 13, color: kPremiumText, height: 1.45),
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

  Widget _buildLogoPicker({
    required String? path,
    required String title,
    required VoidCallback onPick,
    required VoidCallback onRemove,
  }) {
    final logo = KopSuratRepository.logoImage(path);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: AppTheme.cardDecoration(radius: kRadiusMd),
      child: Row(
        children: [
          Semantics(
            button: true,
            label: logo != null ? 'Ganti $title' : 'Pilih $title',
            child: InkWell(
              onTap: onPick,
              borderRadius: BorderRadius.circular(kRadiusSm),
              child: Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  color: logo != null ? kCardWhite : kSurface,
                  borderRadius: BorderRadius.circular(kRadiusSm),
                  border: Border.all(color: kBorder),
                ),
                clipBehavior: Clip.antiAlias,
                child: logo != null
                    ? Image(
                        image: logo, fit: BoxFit.contain, gaplessPlayback: true)
                    : const Icon(LucideIcons.imagePlus,
                        color: kTextMuted, size: 26),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: kLabel,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis),
                const SizedBox(height: 2),
                Wrap(
                  spacing: 4,
                  children: [
                    TextButton(
                      onPressed: onPick,
                      style: TextButton.styleFrom(
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        foregroundColor: kPrimary,
                      ),
                      child: Text(logo != null ? 'Ganti logo' : 'Pilih logo'),
                    ),
                    if (logo != null)
                      TextButton(
                        onPressed: onRemove,
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          foregroundColor: kError,
                        ),
                        child: const Text('Hapus'),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ],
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
      padding: EdgeInsets.only(bottom: last ? 0 : 12),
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

  /// Opens [KopDesignScreen]; shows the current default design as a preview.
  Widget _buildDesignTile() {
    final design = KopSuratDesigns.byId(_kop.designId);
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: AppTheme.cardDecoration(radius: kRadiusMd),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () async {
            final designId = await Navigator.push<String>(
              context,
              MaterialPageRoute(
                  builder: (_) => KopDesignScreen(kop: _currentKop)),
            );
            if (designId != null && mounted) {
              setState(() => _kop = _kop.copyWith(designId: designId));
            }
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
                child: KopDesignPreview(kop: _currentKop, designId: design.id),
              ),
              const Divider(height: 1, color: kBorder),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(design.name,
                              style: kLabel,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis),
                          const SizedBox(height: 2),
                          const Text('Ketuk untuk memilih desain lain',
                              style: kCaption),
                        ],
                      ),
                    ),
                    const Icon(LucideIcons.chevronRight,
                        color: kTextMuted, size: 18),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Mirrors the form layout while the saved kop is read from storage.
class _KopSuratSkeleton extends StatelessWidget {
  const _KopSuratSkeleton();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
      children: const [
        SkeletonBox(height: 14),
        SizedBox(height: 6),
        SkeletonBox(width: 220, height: 14),
        SizedBox(height: 28),
        SkeletonBox(width: 80, height: 16),
        SizedBox(height: 14),
        SkeletonBox(height: 96, radius: kRadiusMd),
        SizedBox(height: 12),
        SkeletonBox(height: 96, radius: kRadiusMd),
        SizedBox(height: 28),
        SkeletonBox(width: 140, height: 16),
        SizedBox(height: 14),
        SkeletonBox(height: 52, radius: kRadiusMd),
        SizedBox(height: 12),
        SkeletonBox(height: 52, radius: kRadiusMd),
        SizedBox(height: 12),
        SkeletonBox(height: 52, radius: kRadiusMd),
      ],
    );
  }
}
