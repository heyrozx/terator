import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/data/letter_categories.dart';
import 'package:terator/data/letter_data.dart';
import 'package:terator/persentations/account/account_cubits/cubit/account_cubit.dart';
import 'package:terator/persentations/account/screens/account_create_screen.dart';
import 'package:terator/persentations/kop_surat/screens/kop_surat_screen.dart';
import 'package:terator/persentations/letters/screens/letter_screen.dart';
import 'package:terator/persentations/navbar.dart';
import 'package:terator/persentations/subscription/cubit/subscription_cubit.dart';
import 'package:terator/persentations/subscription/widgets/premium_gate.dart';
import 'package:terator/repositories/account_repository.dart';
import 'package:terator/repositories/kop_surat_repository.dart';
import 'package:terator/utils/custom_snackbar.dart';

/// Guided setup: the user actually creates an Akun Surat, (optionally) sets
/// up a kop surat, then picks a template and goes through the real editor
/// flow. The editor ends on File Saya, which replaces this screen.
class OnboardingScreen extends StatefulWidget {
  /// Opened again from Pengaturan → Panduan Aplikasi: finishing just pops.
  final bool fromSettings;
  const OnboardingScreen({super.key, this.fromSettings = false});

  static const String doneKey = 'onboarding_done';

  static Future<bool> isDone() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(doneKey) ?? false;
  }

  static Future<void> markDone() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(doneKey, true);
  }

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _StepInfo {
  final String label;
  final String title;
  final String description;
  const _StepInfo(this.label, this.title, this.description);
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  static const int _stepAccount = 0;
  static const int _stepKop = 1;
  static const int _stepTemplate = 2;

  static const List<_StepInfo> _steps = [
    _StepInfo(
      'Akun',
      'Buat Akun Surat',
      'Simpan nama, alamat, pendidikan, dan tanda tangan sekali. Data ini '
          'terisi otomatis di setiap surat.',
    ),
    _StepInfo(
      'Kop',
      'Atur kop surat',
      'Tambahkan kop berisi logo dan identitas instansi. Langkah ini '
          'opsional dan khusus pengguna Premium.',
    ),
    _StepInfo(
      'Template',
      'Pilih template dan buat surat',
      'Pilih kategori dan template, isi data surat, pilih Akun Surat, lalu '
          'simpan sebagai PDF. Hasilnya tersimpan di File Saya.',
    ),
  ];

  final AccountRepository _accountRepo = AccountRepository();
  final KopSuratRepository _kopRepo = KopSuratRepository();

  int _step = 0;
  int _accountCount = 0;
  bool _kopConfigured = false;
  bool _isLoading = true;

  bool get _isLast => _step == _steps.length - 1;
  bool get _hasAccount => _accountCount > 0;

  // While the current step still has its own job to do (no account yet, no
  // kop yet), that in-page button is the screen's one primary action and the
  // bottom "next" button steps back to an outline.
  bool get _stepActionIsPrimary =>
      (_step == _stepAccount && !_hasAccount) ||
      (_step == _stepKop && !_kopConfigured);

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  Future<void> _refresh() async {
    final accounts = await _accountRepo.all();
    final kop = await _kopRepo.get();
    if (!mounted) return;
    setState(() {
      _accountCount = accounts.length;
      _kopConfigured = kop.isConfigured;
      _isLoading = false;
    });
  }

  Future<void> _finish() async {
    await OnboardingScreen.markDone();
    if (!mounted) return;
    if (widget.fromSettings) {
      Navigator.pop(context);
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const Navbar()),
    );
  }

  void _goTo(int step) => setState(() => _step = step);

  void _next() {
    if (_step == _stepAccount && !_hasAccount) {
      CustomSnackbar.show(context,
          type: SnackbarType.warning,
          message: 'Buat Akun Surat dulu sebelum lanjut.');
      return;
    }
    if (_isLast) {
      _finish();
    } else {
      _goTo(_step + 1);
    }
  }

  Future<void> _createAccount() async {
    final created = await Navigator.push<bool>(
      context,
      MaterialPageRoute(builder: (_) => const AccountCreateScreen()),
    );
    if (!mounted) return;
    if (created == true) {
      context.read<AccountCubit>().getAccounts(isInit: true);
    }
    final hadAccount = _hasAccount;
    await _refresh();
    // First account just created: move on to the next step.
    if (!hadAccount && _hasAccount && _step == _stepAccount) {
      _goTo(_stepKop);
    }
  }

  Future<void> _setupKop() async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const KopSuratScreen()),
    );
    await _refresh();
  }

  Future<void> _openCategory(Map<String, dynamic> cat) async {
    // The editor flow ends by replacing the whole stack with File Saya, so
    // the guide counts as done once the user starts on a template.
    await OnboardingScreen.markDone();
    if (!mounted) return;
    final category = LetterData.listLetters(q: '')[cat['index']];
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => LetterScreen(
          letters: category['letters'],
          title: category['title'],
        ),
      ),
    );
  }

  bool _isStepDone(int step) {
    switch (step) {
      case _stepAccount:
        return _hasAccount;
      case _stepKop:
        return _kopConfigured;
      default:
        return false;
    }
  }

  Duration _motion(BuildContext context, int ms) =>
      MediaQuery.disableAnimationsOf(context)
          ? Duration.zero
          : Duration(milliseconds: ms);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSurface,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildStepIndicator(),
            Expanded(
              child: _isLoading
                  ? _buildLoading()
                  : AnimatedSwitcher(
                      duration: _motion(context, 200),
                      child: SingleChildScrollView(
                        key: ValueKey(_step),
                        padding: const EdgeInsets.fromLTRB(
                            kGutter, kGap, kGutter, kGutter),
                        child: _buildStepContent(),
                      ),
                    ),
            ),
            _buildBottomBar(),
          ],
        ),
      ),
    );
  }

  Widget _buildLoading() {
    return const Padding(
      padding: EdgeInsets.fromLTRB(kGutter, kGap, kGutter, kGutter),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SkeletonBox(width: 90, height: 12),
          SizedBox(height: 10),
          SkeletonBox(width: 220, height: 24),
          SizedBox(height: 14),
          SkeletonBox(height: 14),
          SizedBox(height: 8),
          SkeletonBox(width: 240, height: 14),
          SizedBox(height: 20),
          SkeletonBox(height: 50, radius: kRadiusMd),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(kGutter, 8, 4, 0),
      child: Row(
        children: [
          Image.asset(
            'assets/img/terator_mark.png',
            height: 32,
            fit: BoxFit.contain,
            semanticLabel: 'Terator',
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Panduan memulai',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: kTitle),
                SizedBox(height: 2),
                Text(
                  'Tiga langkah sampai surat pertama jadi PDF',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: kCaption,
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: _finish,
            style: TextButton.styleFrom(foregroundColor: kTextSecondary),
            child: const Text('Lewati'),
          ),
        ],
      ),
    );
  }

  Widget _buildStepIndicator() {
    final children = <Widget>[];
    for (int i = 0; i < _steps.length; i++) {
      if (i > 0) {
        final reached = i <= _step;
        children.add(Expanded(
          child: Container(
            height: 2,
            margin: const EdgeInsets.only(bottom: 22),
            color: reached ? kPrimary : kSurfaceVariant,
          ),
        ));
      }
      children.add(_buildStepDot(i));
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 12, 4, 4),
      child: Row(children: children),
    );
  }

  Widget _buildStepDot(int i) {
    final active = i == _step;
    final done = _isStepDone(i) && !active;
    final reached = i <= _step || done;
    return InkWell(
      borderRadius: BorderRadius.circular(kRadiusSm),
      // Jumping ahead still requires an Akun Surat.
      onTap: () => i > _stepAccount && !_hasAccount ? _next() : _goTo(i),
      child: SizedBox(
        width: 72,
        child: Column(
          children: [
            AnimatedContainer(
              duration: _motion(context, 200),
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: reached ? kPrimary : kSurfaceVariant,
              ),
              child: Center(
                child: done
                    ? const Icon(LucideIcons.check,
                        color: Colors.white, size: 16)
                    : Text(
                        '${i + 1}',
                        style: TextStyle(
                          color: reached ? Colors.white : kTextMuted,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              _steps[i].label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color: active ? kInk : kTextMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    final step = _steps[_step];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Langkah ${_step + 1} dari ${_steps.length}',
          style: kCaption.copyWith(color: kPrimaryDark),
        ),
        const SizedBox(height: 6),
        Text(step.title, style: kTitle),
        const SizedBox(height: 8),
        Text(step.description, style: kBody),
        const SizedBox(height: 20),
        _buildStepAction(),
      ],
    );
  }

  Widget _buildStepAction() {
    switch (_step) {
      case _stepAccount:
        return _buildAccountAction();
      case _stepKop:
        return _buildKopAction();
      case _stepTemplate:
      default:
        return _buildTemplateAction();
    }
  }

  Widget _buildAccountAction() {
    if (!_hasAccount) {
      return AppTheme.primaryButton(
        label: 'Buat Akun Surat',
        icon: LucideIcons.userPlus,
        onTap: _createAccount,
      );
    }
    return Column(
      children: [
        _statusCard(
          icon: LucideIcons.circleCheck,
          iconColor: kSuccess,
          background: kSuccessSoft,
          title: 'Akun Surat siap',
          subtitle: '$_accountCount akun tersimpan dan bisa dipilih saat '
              'membuat surat.',
        ),
        const SizedBox(height: 12),
        AppTheme.secondaryButton(
          label: 'Tambah akun lain',
          icon: LucideIcons.plus,
          onTap: _createAccount,
        ),
      ],
    );
  }

  Widget _buildKopAction() {
    return BlocBuilder<SubscriptionCubit, SubscriptionState>(
      builder: (context, state) {
        if (!state.isPremium) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _statusCard(
                icon: LucideIcons.crown,
                iconColor: kPremiumText,
                background: kPremiumSoft,
                title: 'Fitur Premium',
                subtitle: 'Kop surat bisa diatur sekarang, tapi baru tampil '
                    'di surat setelah upgrade ke Premium. Langkah ini boleh '
                    'dilewati.',
              ),
              const SizedBox(height: 12),
              _kopConfigured
                  ? AppTheme.secondaryButton(
                      label: 'Ubah kop surat',
                      icon: LucideIcons.pencil,
                      onTap: _setupKop,
                    )
                  : AppTheme.primaryButton(
                      label: 'Atur kop surat',
                      icon: LucideIcons.fileText,
                      onTap: _setupKop,
                    ),
              const SizedBox(height: 4),
              TextButton.icon(
                onPressed: () => PremiumGate.show(context),
                icon: const Icon(LucideIcons.crown, size: 18),
                label: const Text('Lihat paket Premium'),
              ),
            ],
          );
        }
        if (_kopConfigured) {
          return Column(
            children: [
              _statusCard(
                icon: LucideIcons.circleCheck,
                iconColor: kSuccess,
                background: kSuccessSoft,
                title: 'Kop surat siap',
                subtitle: 'Aktifkan "Gunakan Kop Surat" di halaman detail '
                    'template untuk memakainya.',
              ),
              const SizedBox(height: 12),
              AppTheme.secondaryButton(
                label: 'Ubah kop surat',
                icon: LucideIcons.pencil,
                onTap: _setupKop,
              ),
            ],
          );
        }
        return AppTheme.primaryButton(
          label: 'Atur kop surat',
          icon: LucideIcons.fileText,
          onTap: _setupKop,
        );
      },
    );
  }

  Widget _buildTemplateAction() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Pilih kategori surat', style: kSectionTitle),
        const SizedBox(height: kGap),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: kGap,
            mainAxisSpacing: kGap,
            mainAxisExtent: 84,
          ),
          itemCount: letterCategories.length,
          itemBuilder: (context, i) {
            final cat = letterCategories[i];
            return Material(
              color: kCardWhite,
              borderRadius: BorderRadius.circular(14),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => _openCategory(cat),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: const BoxDecoration(
                          color: kPrimarySoft,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(cat['icon'] as IconData,
                            color: kPrimary, size: 20),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        cat['label'],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: kInk,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _statusCard({
    required IconData icon,
    required Color iconColor,
    required Color background,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(kRadiusMd),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: iconColor, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: kLabel),
                const SizedBox(height: 2),
                Text(subtitle, style: kCaption.copyWith(color: kTextSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomBar() {
    final String nextLabel;
    if (_isLast) {
      nextLabel = widget.fromSettings ? 'Tutup panduan' : 'Mulai buat surat';
    } else if (_step == _stepKop && !_kopConfigured) {
      nextLabel = 'Lewati langkah ini';
    } else {
      nextLabel = 'Lanjut';
    }
    final bool nextIsPrimary = !_isLoading && !_stepActionIsPrimary;

    return Container(
      // White on the tinted canvas; the contrast separates it, no line.
      padding: const EdgeInsets.fromLTRB(kGutter, 12, kGutter, 12),
      color: kCardWhite,
      child: Row(
        children: [
          if (_step > 0) ...[
            Expanded(
              child: AppTheme.secondaryButton(
                label: 'Kembali',
                onTap: () => _goTo(_step - 1),
              ),
            ),
            const SizedBox(width: kGap),
          ],
          Expanded(
            flex: 2,
            child: nextIsPrimary
                ? AppTheme.primaryButton(label: nextLabel, onTap: _next)
                : AppTheme.secondaryButton(label: nextLabel, onTap: _next),
          ),
        ],
      ),
    );
  }
}
