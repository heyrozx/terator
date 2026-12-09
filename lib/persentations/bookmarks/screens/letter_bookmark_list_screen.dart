import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/data/letter_data.dart';
import 'package:terator/models/bookmark_model.dart';
import 'package:terator/persentations/bookmarks/cubit/bookmark_cubit.dart';
import 'package:terator/persentations/letters/screens/letter_detail_screen.dart';
import 'package:terator/persentations/letters/screens/letter_screen.dart';
import 'package:terator/utils/category_chips.dart';
import 'package:terator/utils/custom_snackbar.dart';
import 'package:terator/utils/search_field.dart';

class LetterBookmarkListScreen extends StatefulWidget {
  const LetterBookmarkListScreen({super.key});

  @override
  State<LetterBookmarkListScreen> createState() =>
      _LetterBookmarkListScreenState();
}

class _LetterBookmarkListScreenState extends State<LetterBookmarkListScreen> {
  String _query = '';

  /// Index into `LetterData.listLetters()`, or null for "Semua".
  int? _categoryIndex;

  /// Template keys of the selected category, or null for "Semua".
  Set<String>? _categoryKeys;

  void _selectCategory(int? index) {
    setState(() {
      _categoryIndex = index;
      _categoryKeys = index == null
          ? null
          : (LetterData.listLetters()[index]['letters'] as List<dynamic>)
              .map((l) => l['key'].toString())
              .toSet();
    });
  }

  List<BookmarkModel> _filter(List<BookmarkModel> bookmarks) {
    final q = _query.trim().toLowerCase();
    return bookmarks.where((b) {
      if (_categoryKeys != null && !_categoryKeys!.contains(b.letterKey)) {
        return false;
      }
      if (q.isEmpty) return true;
      return [b.title, b.subtitle, b.categoryTitle]
          .any((v) => v != null && v.toLowerCase().contains(q));
    }).toList();
  }

  Future<void> _confirmRemoveAll(BuildContext context) async {
    final cubit = context.read<BookmarkCubit>();
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hapus semua bookmark?'),
        content: const Text(
          'Semua template akan dihapus dari daftar tersimpan. '
          'Ini tidak bisa dibatalkan.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            style: TextButton.styleFrom(foregroundColor: kTextSecondary),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            style: TextButton.styleFrom(foregroundColor: kError),
            child: const Text('Hapus semua'),
          ),
        ],
      ),
    );

    if (confirmed != true) return;
    await cubit.removeAll();
    if (!context.mounted) return;
    CustomSnackbar.show(
      context,
      message: 'Semua bookmark dihapus',
      type: SnackbarType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTheme.modernAppBar(
        title: 'Surat tersimpan',
        showBack: true,
        context: context,
        actions: [
          BlocBuilder<BookmarkCubit, BookmarkState>(
            buildWhen: (prev, curr) =>
                prev.bookmarks.isEmpty != curr.bookmarks.isEmpty,
            builder: (context, state) {
              if (state.bookmarks.isEmpty) return const SizedBox.shrink();
              return IconButton(
                tooltip: 'Hapus semua bookmark',
                onPressed: () => _confirmRemoveAll(context),
                icon: const Icon(LucideIcons.trash2, color: kInk, size: 22),
              );
            },
          ),
          const SizedBox(width: 4),
        ],
      ),
      backgroundColor: kSurface,
      body: BlocBuilder<BookmarkCubit, BookmarkState>(
        builder: (context, state) {
          if (state.status == BookmarkStatusCubit.loading) {
            return const _BookmarkSkeleton();
          }
          if (state.status == BookmarkStatusCubit.failure) {
            return Center(
              child: SingleChildScrollView(
                child: EmptyState(
                  icon: LucideIcons.circleAlert,
                  iconColor: kError,
                  title: 'Bookmark gagal dimuat',
                  message: 'Daftar template tersimpan tidak terbaca. '
                      'Coba muat ulang.',
                  actionLabel: 'Muat ulang',
                  onAction: () => context.read<BookmarkCubit>().load(),
                ),
              ),
            );
          }
          if (state.bookmarks.isEmpty) {
            return Center(
              child: SingleChildScrollView(
                child: EmptyState(
                  icon: LucideIcons.bookmark,
                  title: 'Belum ada surat tersimpan',
                  message: 'Ketuk ikon bookmark di halaman template untuk '
                      'menyimpannya di sini.',
                  actionLabel: 'Lihat template',
                  onAction: () => Navigator.pop(context),
                ),
              ),
            );
          }

          final bookmarks = _filter(state.bookmarks);
          return Column(
            children: [
              SearchField(
                hint: 'Cari surat tersimpan',
                onSearch: (q) => setState(() => _query = q),
              ),
              CategoryChips(
                selectedIndex: _categoryIndex,
                onSelected: _selectCategory,
              ),
              Expanded(
                child: bookmarks.isEmpty
                    ? Center(
                        child: SingleChildScrollView(
                          child: EmptyState(
                            icon: LucideIcons.searchX,
                            title: 'Surat tidak ditemukan',
                            message: 'Tidak ada bookmark yang cocok. '
                                'Coba kata kunci atau kategori lain.',
                            actionLabel: _categoryIndex != null
                                ? 'Tampilkan semua kategori'
                                : null,
                            onAction: _categoryIndex != null
                                ? () => _selectCategory(null)
                                : null,
                          ),
                        ),
                      )
                    : ListView(
                        physics: const BouncingScrollPhysics(),
                        padding: const EdgeInsets.only(bottom: 24),
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(
                                kGutter + 4, kSectionGap, kGutter, 8),
                            child: Text(
                              '${bookmarks.length} surat tersimpan',
                              style: kOverline.copyWith(fontFeatures: const [
                                FontFeature.tabularFigures()
                              ]),
                            ),
                          ),
                          CardGroup(
                            children: [
                              for (var i = 0; i < bookmarks.length; i++) ...[
                                if (i > 0) const RowDivider(indent: 66),
                                _buildItem(context, bookmarks[i], i),
                              ],
                            ],
                          ),
                        ],
                      ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildItem(BuildContext context, BookmarkModel bookmark, int index) {
    return LetterTemplateTile(
      title: bookmark.title ?? '',
      subtitle: bookmark.categoryTitle,
      seed: index,
      isPremium: premiumLetterMap[bookmark.letterKey] == true,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (builder) => LetterDetailScreen(
              keyLetter: bookmark.letterKey ?? '',
              title: bookmark.title ?? '',
              subtitle: bookmark.subtitle,
              categoryTitle: bookmark.categoryTitle,
            ),
          ),
        );
      },
    );
  }
}

class _BookmarkSkeleton extends StatelessWidget {
  const _BookmarkSkeleton();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(top: 12, bottom: 24),
      children: [
        const Padding(
          padding: kPaddingPage,
          child: SkeletonBox(height: 48, radius: kRadiusMd),
        ),
        const SizedBox(height: 56),
        const Padding(
          padding: EdgeInsets.fromLTRB(kGutter + 4, kSectionGap, kGutter, 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: SkeletonBox(width: 120, height: 14),
          ),
        ),
        CardGroup(
          children: [
            for (var i = 0; i < 6; i++) ...[
              if (i > 0) const RowDivider(indent: 66),
              const Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: kGutter, vertical: 13),
                child: Row(
                  children: [
                    SkeletonBox(width: 34, height: 48, radius: kRadiusPaper),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SkeletonBox(height: 12),
                          SizedBox(height: 8),
                          SkeletonBox(width: 110, height: 10),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
