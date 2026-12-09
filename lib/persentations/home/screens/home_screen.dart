import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/data/letter_categories.dart';
import 'package:terator/data/letter_data.dart';
import 'package:terator/models/bookmark_model.dart';
import 'package:terator/persentations/ads/widgets/banner_ad_widget.dart';
import 'package:terator/persentations/bookmarks/cubit/bookmark_cubit.dart';
import 'package:terator/persentations/bookmarks/screens/letter_bookmark_list_screen.dart';
import 'package:terator/persentations/letters/screens/letter_detail_screen.dart';
import 'package:terator/persentations/letters/screens/letter_screen.dart';
import 'package:url_launcher/url_launcher.dart';

enum StatusAd { initial, loaded }

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final String _youtubeUrl =
      'https://nexadream.id/tutorial-generate-surat-terator';
  List<Map<String, dynamic>> lettersData = letterDataMap(null);

  List<Map<String, dynamic>> searchLetterData(String q) {
    return lettersData
        .where((e) => (e["title"]).toLowerCase().contains(q.toLowerCase()))
        .toList();
  }

  List<Map<String, dynamic>> listLetters = [];

  // Counted from the registry so the headline never drifts from the real
  // number of templates as new ones are added.
  int _templateCount = 0;

  static const List<Map<String, String>> _popularItems = [
    {
      'key': 'surat_izin_tidak_masuk_sekolah',
      'title': 'Surat Izin Tidak Masuk Sekolah',
    },
    {
      'key': 'surat_lamaran_pekerjaan',
      'title': 'Surat Lamaran Pekerjaan',
    },
    {
      'key': 'surat_pengunduran_diri',
      'title': 'Surat Pengunduran Diri',
    },
    {
      'key': 'surat_keterangan_domisili',
      'title': 'Surat Keterangan Domisili',
    },
  ];

  @override
  void initState() {
    listLetters = LetterData.listLetters(q: '');
    _templateCount = {
      for (final category in listLetters)
        for (final letter in category['letters'] as List) letter['key'],
    }.length;
    super.initState();
  }

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour >= 4 && hour < 11) return 'Selamat pagi';
    if (hour >= 11 && hour < 15) return 'Selamat siang';
    if (hour >= 15 && hour < 18) return 'Selamat sore';
    return 'Selamat malam';
  }

  Future<void> _launchUrl(String url) async {
    if (!await launchUrl(Uri.parse(url),
        mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  void _openTemplate(String key, String title, {String? subtitle}) {
    Navigator.push(context, MaterialPageRoute(builder: (builder) {
      return LetterDetailScreen(
        keyLetter: key,
        title: title,
        subtitle: subtitle,
      );
    }));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSurface,
      body: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverToBoxAdapter(child: _buildIntro()),
          SliverToBoxAdapter(child: _buildPopularSection(context)),
          SliverToBoxAdapter(child: _buildCategoryList(context)),
          SliverToBoxAdapter(
            child: BannerAdWidget(
              margin: const EdgeInsets.only(
                  left: kGutter, right: kGutter, top: kSectionGap),
              placement: BannerPlacement.homePage,
            ),
          ),
          SliverToBoxAdapter(child: _buildBookmarkSection(context)),
          SliverToBoxAdapter(child: _buildTutorialRow()),
          const SliverToBoxAdapter(child: SizedBox(height: kSectionGap)),
        ],
      ),
    );
  }

  Widget _header(String title, {Widget? trailing}) {
    return Padding(
      // A trailing 48dp button brings its own vertical space.
      padding: EdgeInsets.fromLTRB(
          kGutter, kSectionGap + 8, trailing == null ? kGutter : 8, kGap),
      child: Row(
        children: [
          Expanded(child: Text(title, style: kTitle)),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  /// Greeting, the question the app answers, and search. No hero card: the
  /// serif headline on the paper canvas carries the page.
  Widget _buildIntro() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(kGutter, 4, kGutter, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_greeting, style: kCaption),
          const SizedBox(height: 4),
          const Text('Mau buat surat apa hari ini?', style: kDisplay),
          const SizedBox(height: 8),
          Text(
            '$_templateCount template surat resmi, tinggal isi data Anda.',
            style: kBody.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(height: 16),
          _buildSearchField(),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    const noBorder = OutlineInputBorder(
      borderRadius: BorderRadius.all(Radius.circular(kRadiusMd)),
      borderSide: BorderSide.none,
    );
    // TypeAheadField wraps the whole box so the results dropdown is as wide
    // as the search bar, not just the text input.
    return TypeAheadField<Map<String, dynamic>>(
      builder: (context, controller, focusNode) {
        return TextField(
          controller: controller,
          focusNode: focusNode,
          autofocus: false,
          textInputAction: TextInputAction.search,
          style: const TextStyle(fontSize: 15, color: kInk),
          decoration: const InputDecoration(
            hintText: 'Cari template, misalnya surat izin',
            hintStyle: TextStyle(color: kTextMuted, fontSize: 15),
            prefixIcon: Icon(LucideIcons.search, color: kTextMuted, size: 19),
            filled: true,
            fillColor: kSurfaceVariant,
            isDense: true,
            constraints: BoxConstraints(minHeight: 50),
            contentPadding: EdgeInsets.symmetric(vertical: 15),
            border: noBorder,
            enabledBorder: noBorder,
            focusedBorder: noBorder,
          ),
        );
      },
      decorationBuilder: (context, child) => DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(kRadiusMd),
          boxShadow: kShadowFloating,
        ),
        child: Material(
          color: kCardWhite,
          clipBehavior: Clip.antiAlias,
          borderRadius: BorderRadius.circular(kRadiusMd),
          child: child,
        ),
      ),
      emptyBuilder: (context) => const Padding(
        padding: EdgeInsets.all(kGutter),
        child: Text(
          'Template tidak ditemukan. Coba kata lain, misalnya "izin" atau "lamaran".',
          style: kBody,
        ),
      ),
      suggestionsCallback: (pattern) async {
        return searchLetterData(pattern);
      },
      itemBuilder: (context, suggestion) {
        final bool isPremiumLetter =
            premiumLetterMap[suggestion['key']] == true;
        return Padding(
          padding:
              const EdgeInsets.symmetric(horizontal: kGutter, vertical: 10),
          child: Row(
            children: [
              const PaperThumbnail(width: 26),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  suggestion['title'],
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: kLabel.copyWith(fontWeight: FontWeight.w500),
                ),
              ),
              if (isPremiumLetter) ...[
                const SizedBox(width: 8),
                const PremiumBadge(compact: true),
              ],
            ],
          ),
        );
      },
      onSelected: (suggestion) {
        _openTemplate(suggestion['key'], suggestion['title'],
            subtitle: suggestion['subtitle']);
      },
    );
  }

  /// The most used templates as sheets lying on the desk, title underneath.
  Widget _buildPopularSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _header('Sering dipakai'),
        SizedBox(
          height: 212,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: kGutter - 6),
            itemCount: _popularItems.length,
            separatorBuilder: (_, __) => const SizedBox(width: 4),
            itemBuilder: (context, i) {
              final item = _popularItems[i];
              return Semantics(
                button: true,
                label: item['title'],
                excludeSemantics: true,
                child: InkWell(
                  onTap: () => _openTemplate(item['key']!, item['title']!),
                  borderRadius: BorderRadius.circular(kRadiusMd),
                  child: Padding(
                    padding: const EdgeInsets.all(6),
                    child: SizedBox(
                      width: 104,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          PaperThumbnail(
                              width: 104, seed: i * 2, withKop: i == 3),
                          const SizedBox(height: 10),
                          Text(
                            item['title']!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: kInk,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryList(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _header('Kategori'),
        for (var i = 0; i < letterCategories.length; i++) ...[
          if (i > 0) const RowDivider(indent: 54),
          _categoryRow(context, letterCategories[i]),
        ],
      ],
    );
  }

  Widget _categoryRow(BuildContext context, Map<String, dynamic> cat) {
    final category = listLetters[cat['index']];
    final int count = (category['letters'] as List).length;
    return PlainRow(
      leading: Icon(cat['icon'] as IconData, color: kPrimary, size: 20),
      title: cat['label'],
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$count template',
            style: kCaption.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          const SizedBox(width: 6),
          const RowChevron(),
        ],
      ),
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (builder) {
          return LetterScreen(
            letters: category["letters"],
            title: category["title"],
          );
        }));
      },
    );
  }

  Widget _buildBookmarkSection(BuildContext context) {
    return BlocBuilder<BookmarkCubit, BookmarkState>(
      builder: (context, state) {
        if (state.bookmarks.isEmpty) {
          return const SizedBox.shrink();
        }
        final items = state.bookmarks.take(3).toList();
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(
              'Surat tersimpan',
              trailing: TextButton(
                style: TextButton.styleFrom(
                  visualDensity: VisualDensity.compact,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (builder) => const LetterBookmarkListScreen(),
                    ),
                  );
                },
                child: const Text('Lihat semua'),
              ),
            ),
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0) const RowDivider(indent: 64),
              _bookmarkRow(context, items[i], i),
            ],
          ],
        );
      },
    );
  }

  Widget _bookmarkRow(BuildContext context, BookmarkModel bookmark, int i) {
    final isPremiumLetter = premiumLetterMap[bookmark.letterKey] == true;
    return PlainRow(
      leading: PaperThumbnail(width: 30, seed: i + 1),
      title: bookmark.title ?? '',
      subtitle: bookmark.categoryTitle,
      trailing: isPremiumLetter
          ? const PremiumBadge(compact: true)
          : const RowChevron(),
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

  Widget _buildTutorialRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(kGutter, kSectionGap + 8, kGutter, 0),
      child: Material(
        color: kSurfaceVariant,
        borderRadius: BorderRadius.circular(kRadiusLg),
        clipBehavior: Clip.antiAlias,
        child: PlainRow(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          leading:
              const Icon(LucideIcons.circlePlay, color: kPrimary, size: 20),
          title: 'Tonton tutorial',
          subtitle: 'Cara membuat surat pertama, langkah demi langkah',
          trailing:
              const Icon(LucideIcons.externalLink, color: kTextMuted, size: 18),
          onTap: () => _launchUrl(_youtubeUrl),
        ),
      ),
    );
  }
}
