import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_html_to_pdf/flutter_native_html_to_pdf.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path_provider/path_provider.dart';
import 'package:terator/core/platform/html_preview.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/data/letter_data.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/persentations/bookmarks/cubit/bookmark_cubit.dart';
import 'package:terator/persentations/kop_surat/screens/kop_surat_screen.dart';
import 'package:terator/persentations/letters/screens/letter_choose_account_screen.dart';
import 'package:terator/persentations/letters/screens/letter_variable_form_screen.dart';
import 'package:terator/persentations/subscription/cubit/subscription_cubit.dart';
import 'package:terator/persentations/subscription/widgets/premium_gate.dart';
import 'package:terator/repositories/kop_surat_repository.dart';
import 'package:terator/utils/custom_snackbar.dart';

class LetterDetailScreen extends StatefulWidget {
  final String keyLetter;
  final String title;
  final String? subtitle;
  final String? categoryTitle;
  const LetterDetailScreen({
    super.key,
    required this.keyLetter,
    required this.title,
    this.subtitle,
    this.categoryTitle,
  });

  @override
  State<LetterDetailScreen> createState() => _LetterDetailScreenState();
}

class _LetterDetailScreenState extends State<LetterDetailScreen> {
  final KopSuratRepository _kopRepo = KopSuratRepository();
  bool _isLoading = true;
  File? _pdfFile;
  // Web has no native PDF renderer, so the HTML is shown directly instead.
  String? _webHtml;
  bool _kopEnabled = false;
  // The PDF preview is a native platform view; compositing the premium sheet
  // over it makes the sheet animation stutter, so it is hidden meanwhile.
  bool _hidePreview = false;

  // Dummy sample account so the preview shows realistic content
  AccountModel get _sampleAccount => AccountModel(
        name: 'Budi Santoso',
        parentName: 'Ahmad Santoso',
        placeAndDateOfBirth: 'Jakarta, 12 Januari 1995',
        gender: 'Laki-laki',
        religion: 'Islam',
        lastEducation: 'S1',
        educationNumber: '20240001',
        educationClass: 'XII IPA 1',
        educationInstitution: 'SMA Negeri 1 Jakarta',
        educationFaculty: 'Teknik Informatika',
        educationStudyProgram: 'Teknik Informatika',
        educationAddress: 'Jl. Pendidikan No. 10, Jakarta',
        heightOrWeight: '170/65',
        telephone: '081234567890',
        email: 'budi.santoso@example.com',
        maritalStatus: 'Belum Menikah',
        position: 'Staff Administrasi',
        address: 'Jl. Merdeka No. 17, Jakarta Pusat',
        letterCityWritten: 'Jakarta',
      );

  @override
  void initState() {
    super.initState();
    // Defer until after first frame: the native PDF plugin's platform
    // channel can race with build on first open and leave the Future pending.
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final enabled = await _kopRepo.enabledLetters();
      if (mounted) {
        setState(() => _kopEnabled = enabled.contains(widget.keyLetter));
      }
      _generatePdf();
    });
  }

  Future<void> _generatePdf() async {
    final isPremium = context.read<SubscriptionCubit>().state.isPremium;
    try {
      final kopHtml = await _kopRepo.htmlForLetter(
        widget.keyLetter,
        isPremium: isPremium,
      );
      final previewHtml = LetterData.html(
        widget.keyLetter,
        account: _sampleAccount,
      );
      final html = '<div style="margin: 105px 90px">$kopHtml$previewHtml</div>';

      if (kIsWeb) {
        if (mounted) {
          setState(() {
            _webHtml = html;
            _isLoading = false;
          });
        }
        return;
      }

      final tempDir = await getTemporaryDirectory();

      // Single fixed filename, overwritten each open, deleted on dispose,
      // so only one preview file exists at a time for this screen.
      final generatedPdf = await HtmlToPdfConverter().convertHtmlToPdf(
        html: html,
        targetDirectory: tempDir.path,
        targetName: 'letter_detail_preview',
      );

      if (mounted) {
        setState(() {
          _pdfFile = generatedPdf;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (kDebugMode) print('Preview error: $e');
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  Future<void> _showPremiumGate() async {
    setState(() => _hidePreview = true);
    await PremiumGate.show(context);
    if (mounted) setState(() => _hidePreview = false);
  }

  Future<void> _toggleKop(bool value) async {
    if (value) {
      if (!context.read<SubscriptionCubit>().state.isPremium) {
        _showPremiumGate();
        return;
      }
      if (!(await _kopRepo.get()).isConfigured) {
        if (!mounted) return;
        CustomSnackbar.show(context,
            type: SnackbarType.warning,
            message: 'Atur kop surat dulu sebelum memakainya');
        await Navigator.push(
            context, MaterialPageRoute(builder: (_) => const KopSuratScreen()));
        if (!(await _kopRepo.get()).isConfigured) return;
      }
    }
    await _kopRepo.setEnabled(widget.keyLetter, value);
    if (!mounted) return;
    setState(() {
      _kopEnabled = value;
      _isLoading = true;
    });
    _generatePdf();
  }

  void _useTemplate() {
    final variables = LetterData.variables(widget.keyLetter);
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (builder) => variables.isEmpty
            ? LetterChooseAccountScreen(
                keyLetter: widget.keyLetter,
                title: widget.title,
              )
            : LetterVariableFormScreen(
                keyLetter: widget.keyLetter,
                title: widget.title,
                variables: variables,
              ),
      ),
    );
  }

  @override
  void dispose() {
    if (_pdfFile != null && _pdfFile!.existsSync()) {
      _pdfFile!.delete().catchError((_) => _pdfFile!);
    }
    super.dispose();
  }

  /// Full title (the app bar may cut it) and what the letter is for.
  void _showLetterInfo(bool isPremiumLetter) {
    final description = LetterData.description(widget.keyLetter);
    final meta = [
      if (widget.categoryTitle != null) widget.categoryTitle!,
      if (widget.subtitle != null) widget.subtitle!,
    ].join(' · ');
    AppTheme.showModernBottomSheet(
      context: context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.title, style: kSectionTitle),
          if (meta.isNotEmpty || isPremiumLetter) ...[
            const SizedBox(height: 8),
            Row(
              children: [
                if (meta.isNotEmpty)
                  Flexible(
                    child: Text(meta,
                        style:
                            const TextStyle(color: kTextMuted, fontSize: 13)),
                  ),
                if (meta.isNotEmpty && isPremiumLetter)
                  const SizedBox(width: 8),
                if (isPremiumLetter) const PremiumBadge(compact: true),
              ],
            ),
          ],
          const SizedBox(height: 12),
          Text(
            description ?? 'Belum ada deskripsi untuk surat ini.',
            style: kBody,
          ),
          const SizedBox(height: 20),
          AppTheme.secondaryButton(
            label: 'Tutup',
            onTap: () => Navigator.pop(context),
          ),
        ],
      ),
    );
  }

  void _retryPreview() {
    setState(() => _isLoading = true);
    _generatePdf();
  }

  @override
  Widget build(BuildContext context) {
    final bool isPremiumLetter = premiumLetterMap[widget.keyLetter] == true;

    // Premium can become active while this screen is open (paywall, restore,
    // or RevenueCat answering late at startup): render the preview again so
    // the kop surat appears.
    return BlocListener<SubscriptionCubit, SubscriptionState>(
        listenWhen: (prev, curr) => !prev.isPremium && curr.isPremium,
        listener: (context, _) => _generatePdf(),
        child: Scaffold(
          backgroundColor: kSurface,
          appBar: AppTheme.modernAppBar(
            title: widget.title,
            showBack: true,
            context: context,
            onTitleTap: () => _showLetterInfo(isPremiumLetter),
            actions: [
              BlocBuilder<BookmarkCubit, BookmarkState>(
                builder: (context, state) {
                  final bool isBookmarked =
                      state.keys.contains(widget.keyLetter);
                  return IconButton(
                    tooltip: isBookmarked
                        ? 'Hapus dari bookmark'
                        : 'Simpan ke bookmark',
                    icon: Icon(
                      isBookmarked
                          ? LucideIcons.bookmarkCheck
                          : LucideIcons.bookmark,
                      color: isBookmarked ? kPrimary : kInk,
                      size: 22,
                    ),
                    onPressed: () async {
                      await context.read<BookmarkCubit>().toggle(
                            letterKey: widget.keyLetter,
                            title: widget.title,
                            subtitle: widget.subtitle,
                            categoryTitle: widget.categoryTitle,
                          );
                      if (!context.mounted) return;
                      CustomSnackbar.show(
                        context,
                        type: SnackbarType.success,
                        message: isBookmarked
                            ? 'Template dihapus dari bookmark'
                            : 'Template disimpan ke bookmark',
                      );
                    },
                  );
                },
              ),
              const SizedBox(width: 4),
            ],
          ),
          body: Column(
            children: [
              CardGroup(
                margin: const EdgeInsets.fromLTRB(kGutter, 8, kGutter, 0),
                children: [_buildKopSwitch()],
              ),
              Expanded(
                child: Padding(
                  // The sheet fills the space under the kop card, at the same
                  // width as that card and the bottom button.
                  padding:
                      const EdgeInsets.fromLTRB(kGutter, 12, kGutter, kGutter),
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: kCardWhite,
                      borderRadius: BorderRadius.circular(kRadiusPaper),
                      boxShadow: kShadowPaper,
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: _buildPreviewBody(),
                  ),
                ),
              ),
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
                padding: const EdgeInsets.symmetric(
                    horizontal: kGutter, vertical: 12),
                child: BlocBuilder<SubscriptionCubit, SubscriptionState>(
                  builder: (context, subState) {
                    final locked = isPremiumLetter && !subState.isPremium;
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (locked) ...[
                          const Row(
                            children: [
                              PremiumBadge(compact: true),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Template ini khusus pengguna Premium',
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: kCaption,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                        ],
                        AppTheme.primaryButton(
                          label: 'Gunakan template ini',
                          icon: locked ? LucideIcons.lock : LucideIcons.filePen,
                          onTap: () {
                            if (locked) {
                              _showPremiumGate();
                              return;
                            }
                            _useTemplate();
                          },
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ));
  }

  Widget _buildKopSwitch() {
    return BlocBuilder<SubscriptionCubit, SubscriptionState>(
      builder: (context, subState) {
        final value = _kopEnabled && subState.isPremium;
        return MergeSemantics(
          child: InkWell(
            onTap: () => _toggleKop(!value),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 56),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(kGutter, 10, 12, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            children: [
                              const Flexible(
                                child: Text(
                                  'Gunakan kop surat',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: kLabel,
                                ),
                              ),
                              if (!subState.isPremium) ...[
                                const SizedBox(width: 8),
                                const PremiumBadge(compact: true),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          const Text(
                            'Tampilkan kop di bagian atas surat ini',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: kCaption,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Switch(value: value, onChanged: _toggleKop),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPreviewBody() {
    if (_isLoading) return const _PaperSkeleton();

    if (kIsWeb && _webHtml != null) return HtmlPreview(html: _webHtml!);

    if (_pdfFile == null) {
      return Center(
        child: SingleChildScrollView(
          child: EmptyState(
            icon: LucideIcons.fileX,
            iconColor: kError,
            title: 'Pratinjau gagal dimuat',
            message: 'Surat belum bisa ditampilkan. Coba muat ulang.',
            actionLabel: 'Muat ulang',
            onAction: _retryPreview,
          ),
        ),
      );
    }

    return Offstage(
      offstage: _hidePreview,
      child: PDFView(
        filePath: _pdfFile!.path,
        enableSwipe: true,
        swipeHorizontal: true,
        autoSpacing: false,
        pageFling: false,
        backgroundColor: kCardWhite,
      ),
    );
  }
}

/// Placeholder lines inside the paper sheet while the preview renders.
class _PaperSkeleton extends StatelessWidget {
  const _PaperSkeleton();

  @override
  Widget build(BuildContext context) {
    const widths = [1.0, 0.94, 0.98, 0.62, 1.0, 0.9, 0.96, 0.5];
    return Semantics(
      label: 'Memuat pratinjau surat',
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
        child: LayoutBuilder(
          builder: (context, constraints) => Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child:
                    SkeletonBox(width: constraints.maxWidth * 0.55, height: 12),
              ),
              const SizedBox(height: 24),
              for (final w in widths) ...[
                SkeletonBox(width: constraints.maxWidth * w, height: 8),
                const SizedBox(height: 10),
              ],
              const Spacer(),
              Align(
                alignment: Alignment.centerRight,
                child:
                    SkeletonBox(width: constraints.maxWidth * 0.35, height: 8),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
