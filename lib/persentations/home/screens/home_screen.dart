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
import 'package:terator/persentations/navbar.dart';
import 'package:terator/repositories/account_repository.dart';
import 'package:terator/repositories/letter_repository.dart';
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

  // Null until loaded. Beranda is rebuilt each time its tab is opened, so
  // loading once in initState keeps these current.
  int? _letterCount;
  int? _accountCount;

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
    _loadCounts();
  }

  Future<void> _loadCounts() async {
    final letters = await LetterRepository().count();
    final accounts = await AccountRepository().count();
    if (!mounted) return;
    setState(() {
      _letterCount = letters;
      _accountCount = accounts;
    });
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
          SliverToBoxAdapter(child: _buildQuickStats()),
          SliverToBoxAdapter(
            child: BannerAdWidget(
              margin: const EdgeInsets.only(left: 20, right: 20, top: 20),
              placement: BannerPlacement.homePage,
            ),
          ),
          SliverToBoxAdapter(
            child: _sectionHeader('Kategori surat',
                padding: const EdgeInsets.fromLTRB(20, 28, 20, 12)),
          ),
          SliverToBoxAdapter(child: _buildCategoryList(context)),
          SliverToBoxAdapter(child: _buildPopularSection(context)),
          SliverToBoxAdapter(child: _buildBookmarkSection(context)),
          SliverToBoxAdapter(child: _buildTutorialRow()),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }

  Widget _sectionHeader(
    String title, {
    Widget? trailing,
    EdgeInsets padding = const EdgeInsets.fromLTRB(20, 28, 20, 12),
  }) {
    return Padding(
      padding: padding,
      child: Row(
        children: [
          Expanded(child: Text(title, style: kSectionTitle)),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  Widget _buildIntro() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(_greeting, style: kBody.copyWith(fontWeight: FontWeight.w500)),
          const SizedBox(height: 4),
          const Text('Mau buat surat apa hari ini?', style: kTitleLarge),
          const SizedBox(height: 6),
          Text('$_templateCount template surat resmi siap diisi', style: kBody),
          const SizedBox(height: 16),
          _buildSearchField(),
        ],
      ),
    );
  }

  Widget _buildSearchField() {
    // TypeAheadField wraps the whole box so the results dropdown is as wide
    // as the search bar, not just the text input.
    return TypeAheadField<Map<String, dynamic>>(
      builder: (context, controller, focusNode) {
        return TextField(
          controller: controller,
          focusNode: focusNode,
          autofocus: false,
          textInputAction: TextInputAction.search,
          style: const TextStyle(fontSize: 14, color: kInk),
          decoration: InputDecoration(
            hintText: 'Cari template, misalnya surat izin',
            hintStyle: const TextStyle(color: kTextMuted, fontSize: 14),
            prefixIcon:
                const Icon(LucideIcons.search, color: kTextMuted, size: 20),
            filled: true,
            fillColor: kCardWhite,
            contentPadding: const EdgeInsets.symmetric(vertical: 15),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(kRadiusMd),
              borderSide: const BorderSide(color: kBorder),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(kRadiusMd),
              borderSide: const BorderSide(color: kBorder),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(kRadiusMd),
              borderSide: const BorderSide(color: kPrimary, width: 1.5),
            ),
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
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadiusMd),
            side: const BorderSide(color: kBorder),
          ),
          child: child,
        ),
      ),
      emptyBuilder: (context) => const Padding(
        padding: EdgeInsets.all(16),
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
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Row(
            children: [
              const PaperThumbnail(width: 28),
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

  Widget _buildQuickStats() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
      child: Row(
        children: [
          Expanded(
            child: _statTile(
              value: _letterCount,
              label: 'Surat dibuat',
              onTap: () => Navbar.switchTab(context, 1),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _statTile(
              value: _accountCount,
              label: 'Akun Surat',
              onTap: () => Navbar.switchTab(context, 2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _statTile({
    required int? value,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: kCardWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kRadiusMd),
        side: const BorderSide(color: kBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 26,
                child: value == null
                    ? const Align(
                        alignment: Alignment.centerLeft,
                        child: SkeletonBox(width: 32, height: 20),
                      )
                    : Text(
                        '$value',
                        style: kTitle.copyWith(
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
              ),
              const SizedBox(height: 2),
              Text(label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: kCaption),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryList(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        mainAxisExtent: 56,
      ),
      itemCount: letterCategories.length,
      itemBuilder: (context, i) {
        final cat = letterCategories[i];
        final category = listLetters[cat['index']];
        final int count = (category['letters'] as List).length;
        return Material(
          color: kCardWhite,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(kRadiusMd),
            side: const BorderSide(color: kBorder),
          ),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (builder) {
                return LetterScreen(
                  letters: category["letters"],
                  title: category["title"],
                );
              }));
            },
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Icon(cat['icon'] as IconData, color: kPrimary, size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      cat['label'],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: kLabel,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Text('$count', style: kCaption),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPopularSection(BuildContext context) {
    const double paperWidth = 72;
    const double itemWidth = 96;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader('Sering dipakai'),
        SizedBox(
          height: 160,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
            itemCount: _popularItems.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, i) {
              final item = _popularItems[i];
              return SizedBox(
                width: itemWidth,
                child: InkWell(
                  borderRadius: BorderRadius.circular(kRadiusSm),
                  onTap: () => _openTemplate(item['key']!, item['title']!),
                  child: Column(
                    children: [
                      PaperThumbnail(width: paperWidth, seed: i * 2),
                      const SizedBox(height: 8),
                      Text(
                        item['title']!,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: kCaption.copyWith(
                          color: kInk,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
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
            _sectionHeader(
              'Surat tersimpan',
              padding: const EdgeInsets.fromLTRB(20, 20, 8, 4),
              trailing: TextButton(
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
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: AppTheme.cardDecoration(radius: kRadiusMd),
              clipBehavior: Clip.antiAlias,
              child: Material(
                type: MaterialType.transparency,
                child: Column(
                  children: [
                    for (var i = 0; i < items.length; i++) ...[
                      if (i > 0)
                        const Divider(height: 1, thickness: 1, color: kBorder),
                      _bookmarkRow(context, items[i], i),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _bookmarkRow(BuildContext context, BookmarkModel bookmark, int i) {
    final isPremiumLetter = premiumLetterMap[bookmark.letterKey] == true;
    return InkWell(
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
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            PaperThumbnail(width: 32, seed: i + 1),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                bookmark.title ?? '',
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: kLabel,
              ),
            ),
            if (isPremiumLetter) ...[
              const SizedBox(width: 8),
              const PremiumBadge(compact: true),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildTutorialRow() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 0),
      child: Material(
        color: kCardWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kRadiusMd),
          side: const BorderSide(color: kBorder),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _launchUrl(_youtubeUrl),
          child: const Padding(
            padding: EdgeInsets.all(14),
            child: Row(
              children: [
                Icon(LucideIcons.circlePlay, color: kPrimary, size: 24),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Tonton tutorial', style: kLabel),
                      SizedBox(height: 2),
                      Text(
                        'Cara membuat surat pertama, langkah demi langkah',
                        style: kCaption,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: 8),
                Icon(LucideIcons.externalLink, color: kTextMuted, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
