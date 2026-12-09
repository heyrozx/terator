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
      'Simpan nama, alamat, pendidikan, dan tanda tangan sekali, lalu data '
          'ini terisi otomatis di setiap surat.',
    ),
    _StepInfo(
      'Kop',
      'Atur kop surat',
      'Tambahkan logo dan identitas instansi di bagian atas surat, opsional '
          'dan khusus pengguna Premium.',
    ),
    _StepInfo(
      'Template',
      'Pilih template dan buat surat',
      'Pilih template, isi data surat, pilih Akun Surat, lalu simpan '
          'sebagai PDF di File Saya.',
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
            Expanded(
              child: _isLoading
                  ? _buildLoading()
                  : AnimatedSwitcher(
                      duration: _motion(context, 200),
                      child: SingleChildScrollView(
                        key: ValueKey(_step),
                        padding: const EdgeInsets.only(bottom: kGutter),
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
      padding: EdgeInsets.fromLTRB(kGutter, 16, kGutter, kGutter),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(child: SkeletonBox(width: 110, height: 155, radius: 3)),
          SizedBox(height: 28),
          SkeletonBox(width: 220, height: 26),
          SizedBox(height: 14),
          SkeletonBox(height: 14),
          SizedBox(height: 8),
          SkeletonBox(width: 240, height: 14),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(kGutter, 6, 8, 0),
      child: Row(
        children: [
          Image.asset(
            'assets/img/terator_mark.png',
            height: 24,
            fit: BoxFit.contain,
            semanticLabel: 'Terator',
          ),
          const SizedBox(width: 16),
          Expanded(child: _buildStepIndicator()),
          TextButton(
            onPressed: _finish,
            style: TextButton.styleFrom(
              foregroundColor: kTextSecondary,
              minimumSize: const Size(48, 48),
            ),
            child: const Text('Lewati'),
          ),
        ],
      ),
    );
  }

  /// Three short bars: brand blue for the current step and steps reached,
  /// hairline colour for the rest. Each bar is a 48dp tap target.
  Widget _buildStepIndicator() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        for (int i = 0; i < _steps.length; i++) _buildStepBar(i),
      ],
    );
  }

  Widget _buildStepBar(int i) {
    final active = i == _step;
    final reached = i <= _step || _isStepDone(i);
    return Tooltip(
      message: 'Langkah ${i + 1}: ${_steps[i].label}',
      child: Semantics(
        button: true,
        selected: active,
        label: 'Langkah ${i + 1} dari ${_steps.length}, ${_steps[i].label}',
        child: InkWell(
          borderRadius: BorderRadius.circular(kRadiusSm),
          // Jumping ahead still requires an Akun Surat.
          onTap: () => i > _stepAccount && !_hasAccount ? _next() : _goTo(i),
          child: SizedBox(
            width: 40,
            height: 48,
            child: Center(
              child: AnimatedContainer(
                duration: _motion(context, 200),
                width: active ? 28 : 18,
                height: 3,
                decoration: BoxDecoration(
                  color: reached ? kPrimary : kBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStepContent() {
    final step = _steps[_step];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        SizedBox(
          height: 180,
          width: double.infinity,
          child: ExcludeSemantics(child: _buildIllustration()),
        ),
        const SizedBox(height: 28),
        Padding(
          padding: kPaddingPage,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Langkah ${_step + 1} dari ${_steps.length}',
                style: kOverline.copyWith(color: kPrimary),
              ),
              const SizedBox(height: 8),
              Text(step.title, style: kTitleLarge),
              const SizedBox(height: 10),
              Text(step.description, style: kBody),
              const SizedBox(height: kSectionGap),
            ],
          ),
        ),
        _buildStepAction(),
      ],
    );
  }

  /// Each step is drawn with the same paper sheets the app uses for letters,
  /// so the guide previews what the user will actually see.
  Widget _buildIllustration() {
    switch (_step) {
      case _stepAccount:
        return Center(
          child: SizedBox(
            width: 190,
            height: 180,
            child: Stack(
              children: [
                const Positioned(
                  left: 20,
                  top: 4,
                  child: PaperThumbnail(width: 118, seed: 2),
                ),
                Positioned(right: 0, bottom: 0, child: _signatureSlip()),
              ],
            ),
          ),
        );
      case _stepKop:
        return const Center(
          child: PaperThumbnail(width: 124, seed: 4, withKop: true),
        );
      case _stepTemplate:
      default:
        return Center(
          child: SizedBox(
            width: 220,
            height: 180,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Transform.translate(
                  offset: const Offset(-52, 10),
                  child: Transform.rotate(
                    angle: -0.12,
                    child: const PaperThumbnail(width: 104, seed: 5),
                  ),
                ),
                Transform.translate(
                  offset: const Offset(52, 10),
                  child: Transform.rotate(
                    angle: 0.12,
                    child: const PaperThumbnail(width: 104, seed: 1),
                  ),
                ),
                const PaperThumbnail(width: 116, seed: 3, withKop: true),
              ],
            ),
          ),
        );
    }
  }

  /// A slip of paper with a signature over a line, like the bottom of a
  /// signed letter: the signature saved in the Akun Surat.
  Widget _signatureSlip() {
    return Container(
      width: 104,
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(kRadiusPaper),
        boxShadow: kShadowPaper,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(LucideIcons.signature, color: kPrimary, size: 30),
          const SizedBox(height: 4),
          Container(height: 1, color: kInk.withValues(alpha: 0.45)),
          const SizedBox(height: 6),
          Container(
            width: 52,
            height: 3,
            decoration: BoxDecoration(
              color: kBorder,
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStepAction() {
    switch (_step) {
      case _stepAccount:
        return Padding(padding: kPaddingPage, child: _buildAccountAction());
      case _stepKop:
        return Padding(padding: kPaddingPage, child: _buildKopAction());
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
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _statusLine(
          'Akun Surat siap. $_accountCount akun tersimpan dan bisa dipilih '
          'saat membuat surat.',
        ),
        const SizedBox(height: 16),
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
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: kPremiumSoft,
                  borderRadius: BorderRadius.circular(kRadiusMd),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 1),
                      child: Icon(LucideIcons.crown,
                          color: kPremiumText, size: 18),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Kop surat bisa diatur sekarang, tapi baru tampil di '
                        'surat setelah upgrade ke Premium. Langkah ini boleh '
                        'dilewati.',
                        style:
                            kBody.copyWith(color: kPremiumText, fontSize: 13.5),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              _kopConfigured
                  ? AppTheme.secondaryButton(
                      label: 'Ubah kop surat',
                      icon: LucideIcons.pencil,
                      onTap: _setupKop,
                    )
                  : AppTheme.primaryButton(
                      label: 'Atur kop surat',
                      icon: LucideIcons.stamp,
                      onTap: _setupKop,
                    ),
              const SizedBox(height: 4),
              TextButton(
                onPressed: () => PremiumGate.show(context),
                style: TextButton.styleFrom(
                  foregroundColor: kPrimary,
                  minimumSize: const Size(48, 48),
                ),
                child: const Text(
                  'Lihat paket Premium',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ],
          );
        }
        if (_kopConfigured) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _statusLine(
                'Kop surat siap. Aktifkan "Gunakan Kop Surat" di halaman '
                'detail template untuk memakainya.',
              ),
              const SizedBox(height: 16),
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
          icon: LucideIcons.stamp,
          onTap: _setupKop,
        );
      },
    );
  }

  Widget _buildTemplateAction() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTheme.overline('Pilih kategori surat',
            padding: const EdgeInsets.fromLTRB(kGutter + 4, 0, kGutter, 8)),
        CardGroup(
          children: [
            for (int i = 0; i < letterCategories.length; i++) ...[
              if (i > 0) const RowDivider(indent: kGutter + 20 + 16),
              PlainRow(
                leading: Icon(letterCategories[i]['icon'] as IconData,
                    color: kPrimary, size: 20),
                title: letterCategories[i]['label'] as String,
                trailing: const RowChevron(),
                onTap: () => _openCategory(letterCategories[i]),
              ),
            ],
          ],
        ),
      ],
    );
  }

  /// Confirmation that a step is already done: a check and one sentence,
  /// no box.
  Widget _statusLine(String text) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 1),
          child: Icon(LucideIcons.circleCheck, color: kSuccess, size: 19),
        ),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: kBody.copyWith(color: kInk))),
      ],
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
      padding: const EdgeInsets.fromLTRB(kGutter, 12, kGutter, 12),
      decoration: const BoxDecoration(
        color: kCardWhite,
        border: Border(top: BorderSide(color: kBorder)),
      ),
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
