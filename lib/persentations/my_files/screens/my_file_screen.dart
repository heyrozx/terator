// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_file_saver/flutter_file_saver.dart';
import 'package:flutter_native_html_to_pdf/flutter_native_html_to_pdf.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:terator/core/generator.dart';
import 'package:terator/core/loading_overlay.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/data/letter_data.dart';
import 'package:terator/models/letter_model.dart';
import 'package:terator/persentations/ads/widgets/banner_ad_widget.dart';
import 'package:terator/persentations/navbar.dart';
import 'package:terator/persentations/my_files/cubits/file_cubit/file_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:terator/persentations/my_files/screens/letter_preview_screen.dart';
import 'package:terator/persentations/my_files/screens/my_file_edit_screen.dart';
import 'package:terator/persentations/subscription/cubit/subscription_cubit.dart';
import 'package:terator/persentations/subscription/widgets/premium_gate.dart';
import 'package:terator/repositories/kop_surat_repository.dart';
import 'package:terator/repositories/letter_repository.dart';
import 'package:terator/utils/category_chips.dart';
import 'package:terator/utils/custom_snackbar.dart';
import 'package:terator/utils/search_field.dart';

enum StatusAd { initial, loaded }

class MyFileScreen extends StatefulWidget {
  const MyFileScreen({super.key});

  @override
  State<MyFileScreen> createState() => _MyFileScreenState();
}

class _MyFileScreenState extends State<MyFileScreen> {
  final LetterRepository _letterRepo = LetterRepository();
  final ScrollController _scrollController = ScrollController();
  String _query = '';

  /// Index into `LetterData.listLetters()`, or null for "Semua".
  int? _categoryIndex;

  bool get _isFiltering => _query.trim().isNotEmpty || _categoryIndex != null;

  void _applyFilter() {
    List<String>? names;
    if (_categoryIndex != null) {
      final letters =
          LetterData.listLetters()[_categoryIndex!]['letters'] as List<dynamic>;
      names = letters.map((l) => l['title'].toString()).toList();
    }
    context.read<FileCubit>().applyFilter(query: _query, templateNames: names);
  }

  void _selectCategory(int? index) {
    setState(() => _categoryIndex = index);
    _applyFilter();
  }

  void convert(String htmlData, String name) async {
    if (kIsWeb) {
      Navigator.pop(context);
      CustomSnackbar.show(context,
          type: SnackbarType.warning,
          message: "Ekspor PDF tidak tersedia di web");
      return;
    }
    LoadingOverlay.show(context);
    try {
      var targetPath = await _localPath;
      var targetFileName = name;
      var html = '<div style="margin: 105px 90px">$htmlData</div>';

      var generatedPdfFile = await HtmlToPdfConverter().convertHtmlToPdf(
          html: html, targetDirectory: targetPath!, targetName: targetFileName);

      await FlutterFileSaver().writeFileAsBytes(
        fileName: "$targetFileName - ${getRandomString(5).toUpperCase()}.pdf",
        bytes: await generatedPdfFile.readAsBytes(),
      );
    } catch (e) {
      // Without this the loading overlay stayed on screen for good.
      if (kDebugMode) print('PDF export error: $e');
      LoadingOverlay.hide();
      if (!mounted) return;
      Navigator.pop(context);
      CustomSnackbar.show(context,
          type: SnackbarType.failure, message: "PDF gagal dibuat. Coba lagi.");
      return;
    }

    LoadingOverlay.hide();
    if (!mounted) return;
    Navigator.pop(context);

    CustomSnackbar.show(context,
        type: SnackbarType.success, message: "PDF tersimpan");
  }

  Future<void> shareFile(String htmlData, String name) async {
    if (kIsWeb) {
      Navigator.pop(context);
      CustomSnackbar.show(context,
          type: SnackbarType.warning,
          message: "Ekspor PDF tidak tersedia di web");
      return;
    }
    LoadingOverlay.show(context);
    var targetPath = await _localPath;
    var targetFileName = name;
    var html = '<div style="margin: 105px 90px">$htmlData</div>';

    var generatedPdfFile = await HtmlToPdfConverter().convertHtmlToPdf(
        html: html,
        targetDirectory: targetPath!,
        targetName: "${getRandomString(5)}_$targetFileName");

    LoadingOverlay.hide();
    Navigator.pop(context);
    SharePlus.instance.share(ShareParams(
        files: [XFile(generatedPdfFile.path)], text: 'Share $name'));
  }

  Future<String?> get _localPath async {
    Directory? directory;
    try {
      if (Platform.isIOS) {
        directory = await getApplicationSupportDirectory();
      } else {
        directory = await getExternalStorageDirectory();
      }
    } catch (err) {
      if (kDebugMode) print("Can-not get download folder path");
    }
    return directory?.path;
  }

  void onScroll() {
    double maxScroll = _scrollController.position.maxScrollExtent;
    double currentScroll = _scrollController.position.pixels;

    if (currentScroll == maxScroll && !context.read<FileCubit>().hasReachMax) {
      context.read<FileCubit>().getFiles(isInit: false);
    }
  }

  Future<void> _refresh() async {
    context.read<FileCubit>().getFiles(isInit: true);
  }

  Future<void> delete(LetterModel letter) async {
    LoadingOverlay.show(context);
    await _letterRepo.delete(letter.id!);
    _refresh();
    LoadingOverlay.hide();

    CustomSnackbar.show(context,
        type: SnackbarType.success, message: "Surat dihapus");
  }

  final DateFormat _storedFormat = DateFormat("yyyy-MM-dd hh:mm:ss");
  final DateFormat _shownFormat = DateFormat("d MMM yyyy", "id_ID");

  String _formatDate(String? date) {
    if (date == null || date.isEmpty) return '';
    try {
      return _shownFormat.format(_storedFormat.parse(date));
    } on FormatException {
      // An unparseable timestamp should not break the whole list.
      return '';
    }
  }

  @override
  void initState() {
    // Fresh screen = no filter (the cubit is global and may hold an old one).
    context.read<FileCubit>().applyFilter();

    _scrollController.addListener(onScroll);
    super.initState();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _openLetterTemplates() => Navbar.switchTab(context, 0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSurface,
      body: RefreshIndicator(
        backgroundColor: kCardWhite,
        color: kPrimary,
        displacement: 20,
        onRefresh: () => _refresh(),
        child: CustomScrollView(
          controller: _scrollController,
          physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics()),
          slivers: [
            const SliverToBoxAdapter(
              child: PageTitle(
                title: 'File Saya',
                caption: 'Surat yang sudah Anda simpan.',
              ),
            ),
            SliverToBoxAdapter(
              child: SearchField(
                padding: const EdgeInsets.symmetric(horizontal: kGutter),
                hint: 'Cari nama file atau jenis surat',
                onSearch: (q) {
                  setState(() => _query = q);
                  _applyFilter();
                },
              ),
            ),
            SliverToBoxAdapter(
              child: CategoryChips(
                selectedIndex: _categoryIndex,
                onSelected: _selectCategory,
              ),
            ),
            SliverToBoxAdapter(
              child: BannerAdWidget(
                placement: BannerPlacement.myFilePage,
              ),
            ),
            // Space between the filter chips and the file list.
            const SliverToBoxAdapter(child: SizedBox(height: 12)),
            SliverToBoxAdapter(
              child: BlocBuilder<FileCubit, FileState>(
                builder: (context, state) {
                  if (state.status == FileStatusCubit.failure) {
                    return EmptyState(
                      icon: LucideIcons.circleAlert,
                      iconColor: kError,
                      title: 'Surat gagal dimuat',
                      message:
                          'Daftar surat tidak bisa dibaca dari penyimpanan. Coba muat ulang.',
                      actionLabel: 'Muat ulang',
                      onAction: _refresh,
                    );
                  }
                  if (state.status != FileStatusCubit.success) {
                    return CardGroup(
                      margin: _listMargin,
                      children: List.generate(
                          5,
                          (i) => Column(children: [
                                const _FileRowSkeleton(),
                                if (i < 4)
                                  const RowDivider(indent: _dividerIndent),
                              ])),
                    );
                  }
                  final letters = state.letters ?? [];
                  if (letters.isEmpty) {
                    if (_isFiltering) {
                      return const EmptyState(
                        icon: LucideIcons.searchX,
                        title: 'Surat tidak ditemukan',
                        message: 'Coba kata kunci atau kategori lain.',
                      );
                    }
                    return EmptyState(
                      icon: LucideIcons.fileText,
                      title: 'Belum ada surat',
                      message:
                          'Surat yang Anda buat dan simpan akan muncul di sini.',
                      actionLabel: 'Buat surat',
                      onAction: _openLetterTemplates,
                    );
                  }
                  // One continuous Fluent card holds every saved letter.
                  return CardGroup(
                    margin: _listMargin,
                    children: [
                      ListView.separated(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        padding: EdgeInsets.zero,
                        itemCount: state.hasReachMax
                            ? letters.length
                            : letters.length + 1,
                        separatorBuilder: (_, __) =>
                            const RowDivider(indent: _dividerIndent),
                        itemBuilder: (context, index) {
                          if (index >= letters.length) {
                            return const _FileRowSkeleton();
                          }
                          final letter = letters[index];
                          return _FileRow(
                            letter: letter,
                            seed: index,
                            date: _formatDate(letter.createdAt),
                            onTap: () => _showDetailFileModal(letter),
                          );
                        },
                      ),
                    ],
                  );
                },
              ),
            ),
            SliverToBoxAdapter(
                child: SizedBox(
                    height:
                        kSectionGap + MediaQuery.paddingOf(context).bottom)),
          ],
        ),
      ),
    );
  }

  /// Adds or removes the kop on a saved letter and persists the new HTML.
  /// Returns whether the change was applied.
  Future<bool> _setKop(LetterModel letter, bool enabled) async {
    final html = KopSuratRepository.stripKop(letter.html ?? '');
    String kop = '';
    if (enabled) {
      if (!context.read<SubscriptionCubit>().state.isPremium) {
        // Carry on with the kop once the user has just bought Premium.
        if (!await PremiumGate.show(context)) return false;
      }
      kop = await KopSuratRepository().configuredHtml();
      if (kop.isEmpty) {
        CustomSnackbar.show(context,
            type: SnackbarType.warning,
            message: 'Atur kop surat dulu di Pengaturan, menu Kop Surat');
        return false;
      }
    }
    final newHtml = '$kop$html';
    await _letterRepo.update({'id': letter.id, 'html': newHtml});
    letter.html = newHtml;
    return true;
  }

  Widget _buildKopSwitch(LetterModel letter, StateSetter setSheetState) {
    final enabled = KopSuratRepository.hasKop(letter.html ?? '');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(LucideIcons.stamp, size: 20, color: kPrimary),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Gunakan kop surat', style: kLabel),
                SizedBox(height: 2),
                Text(
                  'Berlaku untuk pratinjau, edit, bagikan, dan unduh',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: kCaption,
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Switch(
            value: enabled,
            onChanged: (value) async {
              if (await _setKop(letter, value)) setSheetState(() {});
            },
          ),
        ],
      ),
    );
  }

  Future<void> _showDetailFileModal(LetterModel letter) {
    return AppTheme.showModernBottomSheet(
      context: context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            letter.title ?? '',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: kSectionTitle,
          ),
          const SizedBox(height: 2),
          Text(
            letter.name ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: kCaption,
          ),
          const SizedBox(height: 10),
          StatefulBuilder(
            builder: (context, setSheetState) =>
                _buildKopSwitch(letter, setSheetState),
          ),
          const _SheetDivider(groupBreak: true),
          _buildActionTile(
            icon: LucideIcons.eye,
            title: 'Lihat surat',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (builder) {
                return LetterPreviewScreen(
                  htmlContent: letter.html ?? '',
                  title: letter.title ?? 'Pratinjau',
                );
              }));
            },
          ),
          const _SheetDivider(),
          _buildActionTile(
            icon: LucideIcons.squarePen,
            title: 'Edit isi surat',
            onTap: () {
              Navigator.pop(context);
              Navigator.push(context, MaterialPageRoute(builder: (builder) {
                return MyFileEditScreen(letter: letter);
              })).then((value) {
                if (value == true) {
                  _refresh();
                }
              });
            },
          ),
          const _SheetDivider(),
          _buildActionTile(
            icon: LucideIcons.pencilLine,
            title: 'Ubah nama',
            onTap: () {
              Navigator.pop(context);
              _showRenameModal(letter);
            },
          ),
          const _SheetDivider(),
          _buildActionTile(
            icon: LucideIcons.share2,
            title: 'Bagikan PDF',
            onTap: () async {
              shareFile(letter.html ?? '', letter.title ?? '');
            },
          ),
          const _SheetDivider(),
          _buildActionTile(
            icon: LucideIcons.download,
            title: 'Unduh PDF',
            onTap: () async {
              convert(letter.html ?? '', letter.title ?? '');
            },
          ),
          const _SheetDivider(groupBreak: true),
          _buildActionTile(
            icon: LucideIcons.trash2,
            title: 'Hapus surat',
            destructive: true,
            onTap: () {
              Navigator.pop(context);
              _showDeleteDialog(letter);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildActionTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    bool destructive = false,
  }) {
    return PlainRow(
      padding: const EdgeInsets.symmetric(vertical: 13),
      leading: Icon(icon, size: 20, color: destructive ? kError : kPrimary),
      title: title,
      titleColor: destructive ? kError : kInk,
      onTap: onTap,
    );
  }

  Future<void> _rename(LetterModel letter, String title) async {
    LoadingOverlay.show(context);
    await _letterRepo.update({'id': letter.id, 'title': title});
    LoadingOverlay.hide();
    _refresh();
    CustomSnackbar.show(context,
        type: SnackbarType.success, message: "Nama surat diubah");
  }

  Future<void> _showRenameModal(LetterModel letter) async {
    final controller = TextEditingController(text: letter.title ?? '');
    await AppTheme.showModernBottomSheet(
      context: context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text('Ubah nama surat', style: kSectionTitle),
          const SizedBox(height: 2),
          Text(
            letter.name ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: kCaption,
          ),
          const SizedBox(height: kGutter),
          TextFormField(
            controller: controller,
            autofocus: true,
            textInputAction: TextInputAction.done,
            decoration: AppTheme.inputDecoration(
              label: 'Nama file',
              hint: 'Contoh: Surat izin sakit Budi',
            ),
          ),
          const SizedBox(height: kGutter),
          Builder(
            builder: (sheetContext) => AppTheme.primaryButton(
              label: 'Simpan nama',
              onTap: () {
                final title = controller.text.trim();
                if (title.isEmpty) {
                  Fluttertoast.showToast(msg: "Isi nama file dulu");
                  return;
                }
                Navigator.pop(sheetContext);
                if (title != letter.title) _rename(letter, title);
              },
            ),
          ),
        ],
      ),
    );
    // Not disposed: the sheet's future completes as soon as it starts
    // closing, and the field still rebuilds during the exit animation, so
    // disposing here threw "TextEditingController was used after being
    // disposed". It holds no outside listeners and is collected with the
    // sheet.
  }

  Future<void> _showDeleteDialog(LetterModel letter) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Hapus surat ini?'),
          content: const Text(
            'Surat yang dihapus tidak bisa dikembalikan.',
            style: kBody,
          ),
          actions: <Widget>[
            TextButton(
              style: TextButton.styleFrom(foregroundColor: kTextSecondary),
              child: const Text('Batal'),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              style: TextButton.styleFrom(foregroundColor: kError),
              child: const Text('Hapus'),
              onPressed: () {
                Navigator.of(context).pop();
                delete(letter);
              },
            ),
          ],
        );
      },
    );
  }
}

// Text start of a row: gutter + 34px thumbnail + 16px gap.
const double _dividerIndent = kGutter + 34 + 16;

const EdgeInsets _listMargin = EdgeInsets.fromLTRB(kGutter, kGap, kGutter, 0);

/// Hairline between the rows of the options sheet, aligned with their text
/// (icon 20 + the row's 16 gap). A [groupBreak] runs full width and sets the
/// kop setting and the destructive action apart from the file actions.
class _SheetDivider extends StatelessWidget {
  final bool groupBreak;
  const _SheetDivider({this.groupBreak = false});

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: groupBreak ? 17 : 1,
      thickness: 1,
      indent: groupBreak ? 0 : 36,
      color: kBorder,
    );
  }
}

class _FileRow extends StatelessWidget {
  final LetterModel letter;
  final int seed;
  final String date;
  final VoidCallback onTap;

  const _FileRow({
    required this.letter,
    required this.seed,
    required this.date,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final name = letter.name?.trim() ?? '';
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(kGutter, 12, 8, 12),
          child: Row(
            children: [
              PaperThumbnail(
                width: 34,
                seed: seed,
                withKop: KopSuratRepository.hasKop(letter.html ?? ''),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      letter.title ?? '',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: kLabel,
                    ),
                    if (name.isNotEmpty || date.isNotEmpty) ...[
                      const SizedBox(height: 3),
                      Row(
                        children: [
                          if (name.isNotEmpty)
                            Flexible(
                              child: Text(
                                name,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: kCaption,
                              ),
                            ),
                          if (name.isNotEmpty && date.isNotEmpty)
                            const Text(' · ', style: kCaption),
                          // Dates in tabular figures so they line up row to
                          // row; never truncated in favour of the name.
                          if (date.isNotEmpty)
                            Text(
                              date,
                              maxLines: 1,
                              style: kCaption.copyWith(fontFeatures: const [
                                FontFeature.tabularFigures()
                              ]),
                            ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Opsi surat',
                onPressed: onTap,
                icon: const Icon(LucideIcons.ellipsis,
                    color: kTextSecondary, size: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FileRowSkeleton extends StatelessWidget {
  const _FileRowSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: kGutter, vertical: 12),
      child: Row(
        children: [
          SkeletonBox(width: 34, height: 48, radius: kRadiusPaper),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(height: 12, width: 180),
                SizedBox(height: 8),
                SkeletonBox(height: 10, width: 120),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
