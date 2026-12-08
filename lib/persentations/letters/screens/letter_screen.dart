import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/data/letter_data.dart';
import 'package:terator/persentations/ads/widgets/banner_ad_widget.dart';
import 'package:terator/persentations/letters/screens/letter_detail_screen.dart';
import 'package:terator/utils/search_field.dart';

class LetterScreen extends StatefulWidget {
  final List<Map<String, dynamic>> letters;
  final String title;
  const LetterScreen({super.key, required this.letters, required this.title});

  @override
  State<LetterScreen> createState() => _LetterScreenState();
}

class _LetterScreenState extends State<LetterScreen> {
  String _query = '';

  List<Map<String, dynamic>> get _filteredLetters {
    if (_query.trim().isEmpty) return widget.letters;
    final q = _query.toLowerCase().trim();
    return widget.letters
        .where((e) =>
            (e['title'] as String).toLowerCase().contains(q) ||
            ((e['subtitle'] as String?) ?? '').toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredLetters;
    return Scaffold(
      appBar: AppTheme.modernAppBar(
        title: widget.title,
        showBack: true,
        context: context,
      ),
      backgroundColor: kSurface,
      body: Stack(
        children: [
          CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics()),
            slivers: [
              SliverToBoxAdapter(
                child: SearchField(
                  hint: 'Cari template',
                  onSearch: (value) => setState(() => _query = value),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding:
                      const EdgeInsets.fromLTRB(kGutter, 12, kGutter, kGap),
                  child: Text(
                    '${filtered.length} template',
                    style: kCaption.copyWith(
                        fontFeatures: const [FontFeature.tabularFigures()]),
                  ),
                ),
              ),
              if (filtered.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: Align(
                    alignment: const Alignment(0, -0.4),
                    child: EmptyState(
                      icon: LucideIcons.searchX,
                      title: 'Template tidak ditemukan',
                      message: 'Tidak ada template "${_query.trim()}" '
                          'di kategori ini. Coba kata kunci lain.',
                    ),
                  ),
                )
              else
                SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final letter = filtered[index];
                      return LetterTemplateTile(
                        title: letter['title'],
                        subtitle: letter['subtitle'],
                        seed: index,
                        isPremium: premiumLetterMap[letter['key']] == true,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (builder) => LetterDetailScreen(
                                keyLetter: letter['key'],
                                title: letter['title'],
                                subtitle: letter['subtitle'],
                                categoryTitle: widget.title,
                              ),
                            ),
                          );
                        },
                      );
                    },
                    childCount: filtered.length,
                  ),
                ),
              const SliverToBoxAdapter(child: SizedBox(height: 80)),
            ],
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: BannerAdWidget(
              margin: const EdgeInsets.symmetric(horizontal: kGutter),
              placement: BannerPlacement.settingPage,
            ),
          ),
        ],
      ),
    );
  }
}

/// A template row: mini paper sheet, title, optional caption and a Premium
/// badge. Shared with the bookmark list so both lists read the same.
class LetterTemplateTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final int seed;
  final bool isPremium;
  final VoidCallback onTap;

  const LetterTemplateTile({
    super.key,
    required this.title,
    required this.seed,
    required this.isPremium,
    required this.onTap,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(kGutter, 0, kGutter, kGap),
      child: Material(
        color: kCardWhite,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 10, 12),
            child: Row(
              children: [
                PaperThumbnail(width: 36, seed: seed),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: kLabel.copyWith(fontSize: 14.5),
                      ),
                      if (subtitle != null && subtitle!.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          subtitle!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: kCaption,
                        ),
                      ],
                      if (isPremium) ...[
                        const SizedBox(height: 4),
                        const PremiumBadge(compact: true),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(LucideIcons.chevronRight,
                    color: kTextMuted, size: 18),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
