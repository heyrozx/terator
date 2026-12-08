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
              const PremiumBadge(),
              const SizedBox(height: 12),
              const Text('Buka fitur Premium', style: kTitle),
              const SizedBox(height: 6),
              const Text(
                'Berlangganan Premium untuk membuka fitur berikut.',
                style: kBody,
              ),
              const SizedBox(height: 20),
              const PremiumBenefitList(),
              const SizedBox(height: 8),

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

/// What Premium unlocks. Every row maps to a check in the code: premium
/// templates (`premiumLetterMap`), kop surat on letters, the Akun Surat limit
/// in `AccountScreen` (free users stop at 4) and `BannerAdWidget`.
class PremiumBenefitList extends StatelessWidget {
  const PremiumBenefitList({super.key});

  static const List<(String, String)> _benefits = [
    (
      'Template surat Premium',
      'Semua template bertanda Premium bisa dipakai.',
    ),
    (
      'Kop surat di surat',
      'Pasang kop instansi Anda di surat yang dibuat.',
    ),
    (
      'Lebih dari 4 Akun Surat',
      'Simpan data lebih banyak orang untuk dibuatkan surat.',
    ),
    (
      'Tanpa iklan',
      'Banner iklan tidak tampil lagi di aplikasi.',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (title, desc) in _benefits)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 1),
                  child: Icon(LucideIcons.check, color: kPrimary, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: kLabel),
                      const SizedBox(height: 2),
                      Text(desc, style: kBody.copyWith(fontSize: 13)),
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
