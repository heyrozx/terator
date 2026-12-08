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
          SliverToBoxAdapter(child: _buildHero()),
          SliverToBoxAdapter(child: _buildQuickStats()),
          SliverToBoxAdapter(
            child: BannerAdWidget(
              margin: const EdgeInsets.only(
                  left: kGutter, right: kGutter, top: kGutter),
              placement: BannerPlacement.homePage,
            ),
          ),
          SliverToBoxAdapter(child: _sectionHeader('Kategori surat')),
          SliverToBoxAdapter(child: _buildCategoryGrid(context)),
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
    EdgeInsets padding =
        const EdgeInsets.fromLTRB(kGutter, kSectionGap, kGutter, kGap),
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

  /// Primary-blue card with the greeting, search, and two letter sheets
  /// peeking out of the right edge: the one picture of what the app makes.
  Widget _buildHero() {
    return Container(
      margin: const EdgeInsets.fromLTRB(kGutter, kGap, kGutter, 0),
      decoration: BoxDecoration(
        color: kPrimary,
        borderRadius: BorderRadius.circular(kRadiusXl),
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned(
            top: 34,
            right: 46,
            child: Transform.rotate(
              angle: -0.08,
              child: const ExcludeSemantics(
                child: PaperThumbnail(width: 56, seed: 3),
              ),
            ),
          ),
          Positioned(
            top: 12,
            right: -10,
            child: Transform.rotate(
              angle: 0.08,
              child: const ExcludeSemantics(
                child: PaperThumbnail(width: 64, seed: 1, withKop: true),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(kGutter),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  // Keeps the copy clear of the paper sheets.
                  padding: const EdgeInsets.only(right: 96),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _greeting,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.7),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Mau buat surat apa hari ini?',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          height: 1.25,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '$_templateCount template surat resmi siap diisi',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 13,
                          fontFeatures: const [FontFeature.tabularFigures()],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: kGutter),
                _buildSearchField(),
              ],
            ),
          ),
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
          style: const TextStyle(fontSize: 14, color: kInk),
          decoration: const InputDecoration(
            hintText: 'Cari template, misalnya surat izin',
            hintStyle: TextStyle(color: kTextMuted, fontSize: 14),
            prefixIcon: Icon(LucideIcons.search, color: kTextMuted, size: 20),
            filled: true,
            fillColor: kCardWhite,
            isDense: true,
            constraints: BoxConstraints(minHeight: 48),
            contentPadding: EdgeInsets.symmetric(vertical: 14),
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
      padding: const EdgeInsets.fromLTRB(kGutter, 12, kGutter, 0),
      child: Row(
        children: [
          Expanded(
            child: _statTile(
              icon: LucideIcons.fileText,
              value: _letterCount,
              label: 'Surat dibuat',
              onTap: () => Navbar.switchTab(context, 1),
            ),
          ),
          const SizedBox(width: kGap),
          Expanded(
            child: _statTile(
              icon: LucideIcons.idCard,
              value: _accountCount,
              label: 'Akun Surat',
              onTap: () => Navbar.switchTab(context, 2),
            ),
          ),
        ],
      ),
    );
  }

  Widget _iconSquare(IconData icon) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: kPrimarySoft,
        borderRadius: BorderRadius.circular(kRadiusSm + 2),
      ),
      child: Icon(icon, color: kPrimary, size: 18),
    );
  }

  Widget _statTile({
    required IconData icon,
    required int? value,
    required String label,
    required VoidCallback onTap,
  }) {
    return Material(
      color: kCardWhite,
      borderRadius: BorderRadius.circular(kRadiusLg),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              _iconSquare(icon),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 25,
                      child: value == null
                          ? const Align(
                              alignment: Alignment.centerLeft,
                              child: SkeletonBox(width: 28, height: 18),
                            )
                          : Text(
                              '$value',
                              style: kTitle.copyWith(
                                fontFeatures: const [
                                  FontFeature.tabularFigures()
                                ],
                              ),
                            ),
                    ),
                    Text(label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: kCaption),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryGrid(BuildContext context) {
    return GridView.builder(
      physics: const NeverScrollableScrollPhysics(),
      padding: kPaddingPage,
      shrinkWrap: true,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        crossAxisSpacing: kGap,
        mainAxisSpacing: kGap,
        childAspectRatio: 0.92,
      ),
      itemCount: letterCategories.length,
      itemBuilder: (context, i) {
        final cat = letterCategories[i];
        final category = listLetters[cat['index']];
        final int count = (category['letters'] as List).length;
        return Material(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(14),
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
                  Text(
                    '$count template',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: kTextMuted,
                      fontSize: 11,
                      fontFeatures: [FontFeature.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPopularSection(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _sectionHeader('Sering dipakai'),
        SizedBox(
          height: 164,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: kPaddingPage,
            itemCount: _popularItems.length,
            separatorBuilder: (_, __) => const SizedBox(width: kGap),
            itemBuilder: (context, i) {
              final item = _popularItems[i];
              return SizedBox(
                width: 132,
                child: Material(
                  color: kCardWhite,
                  borderRadius: BorderRadius.circular(14),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _openTemplate(item['key']!, item['title']!),
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 96,
                            width: double.infinity,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: kSurface,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: PaperThumbnail(width: 56, seed: i * 2),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item['title']!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: kInk,
                              fontSize: 12.5,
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
              // The 48dp button adds its own space above and below.
              padding: const EdgeInsets.fromLTRB(kGutter, kGap, 4, 0),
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
            Container(
              margin: kPaddingPage,
              decoration: AppTheme.cardDecoration(),
              clipBehavior: Clip.antiAlias,
              child: Material(
                type: MaterialType.transparency,
                child: Column(
                  children: [
                    for (var i = 0; i < items.length; i++) ...[
                      if (i > 0)
                        const Divider(
                          height: 1,
                          thickness: 1,
                          color: kBorder,
                          indent: 58,
                        ),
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
      child: Container(
        constraints: const BoxConstraints(minHeight: 56),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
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
      padding: const EdgeInsets.fromLTRB(kGutter, kSectionGap, kGutter, 0),
      child: Material(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(kRadiusLg),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _launchUrl(_youtubeUrl),
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                _iconSquare(LucideIcons.circlePlay),
                const SizedBox(width: 12),
                const Expanded(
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
                const SizedBox(width: 8),
                const Icon(LucideIcons.externalLink,
                    color: kTextMuted, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
