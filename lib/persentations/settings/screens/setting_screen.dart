import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/persentations/ads/widgets/banner_ad_widget.dart';
import 'package:terator/persentations/faq/screens/faq_screen.dart';
import 'package:terator/persentations/kop_surat/screens/kop_surat_screen.dart';
import 'package:terator/persentations/onboarding/screens/onboarding_screen.dart';
import 'package:terator/persentations/settings/screens/about_screen.dart';
import 'package:terator/persentations/settings/screens/disclaimer_screen.dart';
import 'package:terator/persentations/subscription/cubit/subscription_cubit.dart';
import 'package:terator/persentations/subscription/widgets/premium_gate.dart';
import 'package:terator/utils/custom_snackbar.dart';
import 'package:url_launcher/url_launcher.dart';

/// "Pengaturan" tab. It has no app bar of its own: Navbar provides it.
class SettingScreen extends StatefulWidget {
  const SettingScreen({super.key});

  @override
  State<SettingScreen> createState() => _SettingScreenState();
}

class _SettingScreenState extends State<SettingScreen> {
  final String _urlDeveloper =
      'https://play.google.com/store/apps/dev?id=8918426189046119136';
  final String _urlApp =
      'https://play.google.com/store/apps/details?id=com.caraguna.terator';

  Future<void> _launchUrl(String url) async {
    if (!await launchUrl(Uri.parse(url),
        mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  void _push(Widget screen) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
  }

  Future<void> _restorePurchases() async {
    final cubit = context.read<SubscriptionCubit>();
    final result = await cubit.restorePurchases();
    if (!mounted) return;
    CustomSnackbar.show(context,
        type: result ? SnackbarType.success : SnackbarType.warning,
        message: result
            ? 'Pembelian dipulihkan, Premium aktif'
            : 'Pembelian Premium tidak ditemukan. Pastikan Anda memakai akun '
                'Google Play yang sama saat membeli.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSurface,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(kGutter, 12, kGutter, 96),
        children: [
          BannerAdWidget(
            margin: const EdgeInsets.only(bottom: 12),
            placement: BannerPlacement.settingPage,
          ),
          BlocBuilder<SubscriptionCubit, SubscriptionState>(
            builder: (context, state) => _PremiumStatusCard(state: state),
          ),
          _group('Surat', [
            BlocBuilder<SubscriptionCubit, SubscriptionState>(
              builder: (context, state) {
                // Open for everyone so free users can discover the feature;
                // applying it to letters stays premium-only.
                return _tile(
                  icon: LucideIcons.stamp,
                  title: 'Kop surat',
                  badge: state.isPremium ? null : const PremiumBadge(),
                  onTap: () => _push(const KopSuratScreen()),
                );
              },
            ),
          ]),
          _group('Bantuan', [
            _tile(
              icon: LucideIcons.bookOpen,
              title: 'Panduan aplikasi',
              onTap: () => _push(const OnboardingScreen(fromSettings: true)),
            ),
            _tile(
              icon: LucideIcons.circleHelp,
              title: 'Pertanyaan umum (FAQ)',
              onTap: () => _push(const FaqScreen()),
            ),
          ]),
          _group('Langganan', [
            _tile(
              icon: LucideIcons.rotateCcw,
              title: 'Pulihkan pembelian',
              subtitle: 'Untuk Premium yang sudah dibeli di Google Play',
              trailing: const SizedBox.shrink(),
              onTap: _restorePurchases,
            ),
          ]),
          _group('Tentang', [
            _tile(
              icon: LucideIcons.info,
              title: 'Tentang aplikasi',
              onTap: () => _push(const AboutScreen()),
            ),
            _tile(
              icon: LucideIcons.scale,
              title: 'Disclaimer',
              onTap: () => _push(const DisclaimerScreen()),
            ),
            _tile(
              icon: LucideIcons.refreshCw,
              title: 'Cek pembaruan',
              trailing: _externalIcon,
              onTap: () => _launchUrl(_urlApp),
            ),
            _tile(
              icon: LucideIcons.layoutGrid,
              title: 'Aplikasi lainnya',
              trailing: _externalIcon,
              onTap: () => _launchUrl(_urlDeveloper),
            ),
          ]),
          const SizedBox(height: kSectionGap),
          FutureBuilder<PackageInfo>(
            future: PackageInfo.fromPlatform(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const SizedBox.shrink();
              return Text(
                'Terator versi ${snapshot.data!.version}',
                style: kCaption.copyWith(
                    fontFeatures: const [FontFeature.tabularFigures()]),
                textAlign: TextAlign.center,
              );
            },
          ),
        ],
      ),
    );
  }

  static const Widget _externalIcon =
      Icon(LucideIcons.externalLink, color: kTextMuted, size: 18);

  Widget _group(String title, List<Widget> tiles) {
    return Padding(
      padding: const EdgeInsets.only(top: kSectionGap),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: kGap),
            child: Text(title,
                style: kCaption.copyWith(fontWeight: FontWeight.w600)),
          ),
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: AppTheme.cardDecoration(radius: 14),
            child: Material(
              color: Colors.transparent,
              child: Column(
                children: [
                  for (var i = 0; i < tiles.length; i++) ...[
                    // Indented to the title so the icon column reads unbroken.
                    if (i > 0)
                      const Divider(
                          height: 1,
                          thickness: 1,
                          indent: _tileTextStart,
                          color: kBorder),
                    tiles[i],
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  static const double _tileTextStart = 14 + 36 + 12;

  Widget _tile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    String? subtitle,
    Widget? badge,
    Widget? trailing,
  }) {
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 52),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: kPrimarySoft,
                  borderRadius: BorderRadius.circular(kRadiusSm + 2),
                ),
                child: Icon(icon, color: kPrimary, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w500,
                                color: kInk),
                          ),
                        ),
                        if (badge != null) ...[
                          const SizedBox(width: 8),
                          badge,
                        ],
                      ],
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(subtitle,
                          style: kCaption,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 8),
              trailing ??
                  const Icon(LucideIcons.chevronRight,
                      color: kTextMuted, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}

class _PremiumStatusCard extends StatelessWidget {
  final SubscriptionState state;
  const _PremiumStatusCard({required this.state});

  @override
  Widget build(BuildContext context) {
    final isPremium = state.isPremium;
    return Container(
      padding: const EdgeInsets.all(kGutter),
      decoration: AppTheme.cardDecoration(radius: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: kPremiumSoft,
                  borderRadius: BorderRadius.circular(kRadiusSm + 2),
                ),
                child: const Icon(LucideIcons.crown,
                    color: kPremiumText, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isPremium ? 'Premium aktif' : 'Akun gratis',
                      style: kLabel.copyWith(fontSize: 15.5),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      isPremium
                          ? 'Semua template, kop surat, tanpa iklan'
                          : 'Buka template Premium, kop surat, tanpa iklan',
                      style: kCaption.copyWith(fontSize: 12.5),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
          // Premium users never see the upgrade sheet here (CHANGELOG 1.4.1).
          if (!isPremium) ...[
            const SizedBox(height: 12),
            AppTheme.primaryButton(
              label: 'Lihat paket Premium',
              icon: LucideIcons.crown,
              onTap: () => PremiumGate.show(context),
            ),
          ],
        ],
      ),
    );
  }
}
