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
    var targetPath = await _localPath;
    var targetFileName = name;
    var html = '<div style="margin: 105px 90px">$htmlData</div>';

    var generatedPdfFile = await HtmlToPdfConverter().convertHtmlToPdf(
        html: html, targetDirectory: targetPath!, targetName: targetFileName);

    await FlutterFileSaver().writeFileAsBytes(
      fileName: "$targetFileName - ${getRandomString(5).toUpperCase()}.pdf",
      bytes: await generatedPdfFile.readAsBytes(),
    );

    LoadingOverlay.hide();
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
    } catch (_) {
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
            SliverToBoxAdapter(
              child: SearchField(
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
                    return Padding(
                      padding: const EdgeInsets.only(top: kGap),
                      child: Column(
                        children:
                            List.generate(5, (_) => const _FileRowSkeleton()),
                      ),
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
                  return ListView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    padding: const EdgeInsets.only(top: kGap),
                    itemCount:
                        state.hasReachMax ? letters.length : letters.length + 1,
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
                  );
                },
              ),
            ),
            const SliverToBoxAdapter(child: SizedBox(height: 80)),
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
        await PremiumGate.show(context);
        return false;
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
    return Container(
      margin: const EdgeInsets.only(bottom: kGap),
      padding: const EdgeInsets.fromLTRB(14, 8, 8, 8),
      // The sheet itself is white, so the group is set off by the canvas
      // tint instead of an outline.
      decoration: BoxDecoration(
        color: kSurface,
        borderRadius: BorderRadius.circular(kRadiusMd),
      ),
      child: Row(
        children: [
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
          const SizedBox(height: 12),
          StatefulBuilder(
            builder: (context, setSheetState) =>
                _buildKopSwitch(letter, setSheetState),
          ),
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
          _buildActionTile(
            icon: LucideIcons.pencilLine,
            title: 'Ubah nama',
            onTap: () {
              Navigator.pop(context);
              _showRenameModal(letter);
            },
          ),
          _buildActionTile(
            icon: LucideIcons.share2,
            title: 'Bagikan PDF',
            onTap: () async {
              shareFile(letter.html ?? '', letter.title ?? '');
            },
          ),
          _buildActionTile(
            icon: LucideIcons.download,
            title: 'Unduh PDF',
            onTap: () async {
              convert(letter.html ?? '', letter.title ?? '');
            },
          ),
          const Divider(height: 8, indent: 52, color: kBorder),
          _buildActionTile(
            icon: LucideIcons.trash2,
            title: 'Hapus',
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
    return ListTile(
      dense: true,
      contentPadding: EdgeInsets.zero,
      minTileHeight: 48,
      horizontalTitleGap: 12,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kRadiusMd),
      ),
      leading: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: destructive ? kErrorSoft : kPrimarySoft,
          borderRadius: BorderRadius.circular(kRadiusSm + 2),
        ),
        child: Icon(icon, size: 18, color: destructive ? kError : kPrimary),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w600,
          color: destructive ? kError : kInk,
        ),
      ),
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
    controller.dispose();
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
    final meta = [letter.name ?? '', date]
        .where((part) => part.trim().isNotEmpty)
        .join(' · ');
    return Container(
      margin: const EdgeInsets.fromLTRB(kGutter, 0, kGutter, kGap),
      decoration: AppTheme.cardDecoration(radius: 14),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 0, 12),
            child: Row(
              children: [
                PaperThumbnail(
                  width: 36,
                  seed: seed,
                  withKop: KopSuratRepository.hasKop(letter.html ?? ''),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        letter.title ?? '',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: kLabel.copyWith(fontSize: 14.5),
                      ),
                      if (meta.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          meta,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: kCaption.copyWith(fontFeatures: const [
                            FontFeature.tabularFigures()
                          ]),
                        ),
                      ],
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Opsi',
                  onPressed: onTap,
                  icon: const Icon(LucideIcons.moreVertical,
                      color: kTextMuted, size: 20),
                ),
              ],
            ),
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
    return Container(
      margin: const EdgeInsets.fromLTRB(kGutter, 0, kGutter, kGap),
      padding: const EdgeInsets.all(12),
      decoration: AppTheme.cardDecoration(radius: 14),
      child: const Row(
        children: [
          SkeletonBox(width: 36, height: 50, radius: kRadiusPaper),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(height: 12, width: 180),
                SizedBox(height: 8),
                SkeletonBox(height: 10, width: 140),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
