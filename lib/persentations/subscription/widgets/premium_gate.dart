import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/persentations/subscription/cubit/subscription_cubit.dart';
import 'package:terator/persentations/subscription/widgets/subscription_terms.dart';
import 'package:terator/utils/custom_snackbar.dart';

/// Reusable premium gate modal.
/// Shows what Premium includes and opens the paywall.
class PremiumGate {
  /// Show premium gate bottom sheet.
  /// Returns true if user upgraded successfully.
  static Future<bool> show(BuildContext context) async {
    bool upgraded = false;

    await AppTheme.showModernBottomSheet(
      context: context,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.75,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const PremiumHeader(
                title: 'Buka fitur Premium',
                subtitle: 'Berlangganan Premium untuk membuka fitur berikut.',
              ),
              const SizedBox(height: kGutter),
              const PremiumBenefitList(),
              const SizedBox(height: 4),

              // Google Play Subscriptions policy: terms before the paywall.
              const SubscriptionTerms(),
              const SizedBox(height: 8),

              Builder(builder: (ctx) {
                return AppTheme.primaryButton(
                  label: 'Lihat paket Premium',
                  icon: LucideIcons.crown,
                  onTap: () async {
                    Navigator.pop(ctx);
                    final result =
                        await context.read<SubscriptionCubit>().showPaywall();
                    upgraded = result;
                  },
                );
              }),
              const SizedBox(height: 4),
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  style: TextButton.styleFrom(
                    foregroundColor: kTextSecondary,
                    minimumSize: const Size(48, 48),
                  ),
                  onPressed: () async {
                    final result = await context
                        .read<SubscriptionCubit>()
                        .restorePurchases();
                    upgraded = result;
                    if (context.mounted) {
                      Navigator.pop(context);
                      if (result) {
                        CustomSnackbar.show(context,
                            message: 'Pembelian dipulihkan, Premium aktif',
                            type: SnackbarType.success);
                      } else {
                        CustomSnackbar.show(context,
                            message: 'Pembelian Premium tidak ditemukan. '
                                'Pastikan Anda memakai akun Google Play yang '
                                'sama saat membeli.',
                            type: SnackbarType.warning);
                      }
                    }
                  },
                  child: const Text(
                    'Pulihkan pembelian',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );

    return upgraded;
  }
}

/// Crown tile + title, shared by the premium sheet and SubscriptionScreen.
class PremiumHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget? trailing;
  const PremiumHeader({
    super.key,
    required this.title,
    required this.subtitle,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: kPremium,
            borderRadius: BorderRadius.circular(kRadiusMd),
          ),
          child: const Icon(LucideIcons.crown, color: kInk, size: 24),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      title,
                      style: kSectionTitle.copyWith(fontSize: 18),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (trailing != null) ...[
                    const SizedBox(width: 8),
                    trailing!,
                  ],
                ],
              ),
              const SizedBox(height: 2),
              Text(subtitle, style: kCaption.copyWith(fontSize: 13)),
            ],
          ),
        ),
      ],
    );
  }
}

/// What Premium unlocks. Every row maps to a check in the code: premium
/// templates (`premiumLetterMap`), kop surat on letters, the Akun Surat limit
/// in `AccountScreen` (free users stop at 4) and `BannerAdWidget`.
class PremiumBenefitList extends StatelessWidget {
  const PremiumBenefitList({super.key});

  static const List<({IconData icon, String title, String desc})> _benefits =
      [
    (
      icon: LucideIcons.fileText,
      title: 'Template surat Premium',
      desc: 'Semua template bertanda Premium bisa dipakai.',
    ),
    (
      icon: LucideIcons.stamp,
      title: 'Kop surat di surat',
      desc: 'Pasang kop instansi Anda di surat yang dibuat.',
    ),
    (
      icon: LucideIcons.users,
      title: 'Lebih dari 4 Akun Surat',
      desc: 'Simpan data lebih banyak orang untuk dibuatkan surat.',
    ),
    (
      icon: LucideIcons.megaphoneOff,
      title: 'Tanpa iklan',
      desc: 'Banner iklan tidak tampil lagi di aplikasi.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final benefit in _benefits)
          Padding(
            padding: const EdgeInsets.only(bottom: kGap),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: kPremiumSoft,
                    borderRadius: BorderRadius.circular(kRadiusSm),
                  ),
                  child: Icon(benefit.icon, color: kPremiumText, size: 16),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(benefit.title, style: kLabel.copyWith(fontSize: 14)),
                      const SizedBox(height: 1),
                      Text(benefit.desc,
                          style: kCaption.copyWith(fontSize: 12.5)),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
