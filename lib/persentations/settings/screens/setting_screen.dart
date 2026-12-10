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

/// "Pengaturan" tab. Navbar's app bar shows only the logo, so the page title
/// lives in the body.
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

  // Text of a row starts after the gutter, a 20px icon and PlainRow's gap.
  static const double _dividerIndent = kGutter + 20 + 16;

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
        padding: EdgeInsets.only(
            bottom: kSectionGap + MediaQuery.paddingOf(context).bottom),
        children: [
          const PageTitle(title: 'Pengaturan'),
          BlocBuilder<SubscriptionCubit, SubscriptionState>(
            builder: (context, state) => _PremiumStatus(state: state),
          ),
          const BannerAdWidget(
            margin: EdgeInsets.fromLTRB(kGutter, 16, kGutter, 0),
            placement: BannerPlacement.settingPage,
          ),
          AppTheme.overline('Surat'),
          BlocBuilder<SubscriptionCubit, SubscriptionState>(
            builder: (context, state) {
              // Open for everyone so free users can discover the feature;
              // applying it to letters stays premium-only.
              return CardGroup(children: [
                PlainRow(
                  leading: _icon(LucideIcons.stamp),
                  title: 'Kop surat',
                  trailing: state.isPremium
                      ? const RowChevron()
                      : const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            PremiumBadge(compact: true),
                            SizedBox(width: 8),
                            RowChevron(),
                          ],
                        ),
                  onTap: () => _push(const KopSuratScreen()),
                ),
              ]);
            },
          ),
          AppTheme.overline('Bantuan'),
          CardGroup(children: [
            PlainRow(
              leading: _icon(LucideIcons.bookOpen),
              title: 'Panduan aplikasi',
              trailing: const RowChevron(),
              onTap: () => _push(const OnboardingScreen(fromSettings: true)),
            ),
            const RowDivider(indent: _dividerIndent),
            PlainRow(
              leading: _icon(LucideIcons.circleHelp),
              title: 'Pertanyaan umum (FAQ)',
              trailing: const RowChevron(),
              onTap: () => _push(const FaqScreen()),
            ),
          ]),
          AppTheme.overline('Langganan'),
          CardGroup(children: [
            PlainRow(
              leading: _icon(LucideIcons.rotateCcw),
              title: 'Pulihkan pembelian',
              subtitle: 'Untuk Premium yang sudah dibeli di Google Play',
              onTap: _restorePurchases,
            ),
          ]),
          AppTheme.overline('Tentang'),
          CardGroup(children: [
            PlainRow(
              leading: _icon(LucideIcons.info),
              title: 'Tentang aplikasi',
              trailing: const RowChevron(),
              onTap: () => _push(const AboutScreen()),
            ),
            const RowDivider(indent: _dividerIndent),
            PlainRow(
              leading: _icon(LucideIcons.scale),
              title: 'Disclaimer',
              trailing: const RowChevron(),
              onTap: () => _push(const DisclaimerScreen()),
            ),
            const RowDivider(indent: _dividerIndent),
            PlainRow(
              leading: _icon(LucideIcons.refreshCw),
              title: 'Cek pembaruan',
              subtitle: 'Buka Terator di Google Play',
              trailing: _externalIcon,
              onTap: () => _launchUrl(_urlApp),
            ),
            const RowDivider(indent: _dividerIndent),
            PlainRow(
              leading: _icon(LucideIcons.layoutGrid),
              title: 'Aplikasi lainnya',
              trailing: _externalIcon,
              onTap: () => _launchUrl(_urlDeveloper),
            ),
          ]),
          FutureBuilder<PackageInfo>(
            future: PackageInfo.fromPlatform(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const SizedBox.shrink();
              return Padding(
                padding: const EdgeInsets.fromLTRB(
                    kGutter + 4, kSectionGap, kGutter, 0),
                child: Text(
                  'Terator versi ${snapshot.data!.version}',
                  style: kCaption.copyWith(
                      fontFeatures: const [FontFeature.tabularFigures()]),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  static const Widget _externalIcon =
      Icon(LucideIcons.externalLink, color: kTextMuted, size: 18);

  static Widget _icon(IconData icon) => Icon(icon, size: 20, color: kPrimary);
}

/// White card at the top: the upgrade action for free users, a quiet note
/// for Premium users.
class _PremiumStatus extends StatelessWidget {
  final SubscriptionState state;
  const _PremiumStatus({required this.state});

  @override
  Widget build(BuildContext context) {
    final isPremium = state.isPremium;
    return Container(
      margin: kPaddingPage,
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  isPremium ? 'Premium aktif' : 'Anda memakai versi gratis',
                  style: kSectionTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              if (isPremium)
                const PremiumBadge()
              else
                const Icon(LucideIcons.crown, size: 20, color: kPremium),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            isPremium
                ? 'Semua template dan kop surat terbuka, tanpa iklan.'
                : 'Premium membuka semua template, kop surat, dan '
                    'menghilangkan iklan.',
            style: kBody,
          ),
          // Premium users never see the upgrade sheet here (CHANGELOG 1.4.1).
          if (!isPremium) ...[
            const SizedBox(height: 14),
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
