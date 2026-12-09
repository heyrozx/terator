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
    bool openPaywall = false;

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
              const SizedBox(height: 12),
              const PremiumBenefitList(),
              const SizedBox(height: 8),

              // Google Play Subscriptions policy: terms before the paywall.
              const SubscriptionTerms(),
              const SizedBox(height: 8),

              Builder(builder: (ctx) {
                return AppTheme.primaryButton(
                  label: 'Lihat paket Premium',
                  icon: LucideIcons.crown,
                  onTap: () {
                    openPaywall = true;
                    Navigator.pop(ctx);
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

    // The paywall opens after the sheet has closed, and show() waits for it,
    // so callers get the real purchase result.
    if (openPaywall && context.mounted) {
      upgraded = await context.read<SubscriptionCubit>().showPaywall();
    }
    return upgraded;
  }
}

/// Title with a one-line explanation, shared by the premium sheet
/// and SubscriptionScreen. [trailing] sits after the title (e.g. a badge).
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(
              child: Text(
                title,
                style: kTitleLarge,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (trailing != null) ...[
              const SizedBox(width: 10),
              trailing!,
            ],
          ],
        ),
        const SizedBox(height: 6),
        Text(subtitle, style: kBody),
      ],
    );
  }
}

/// What Premium unlocks. Every row maps to a check in the code: premium
/// templates (`premiumLetterMap`), kop surat on letters, the Akun Surat limit
/// in `AccountScreen` (free users stop at 4) and `BannerAdWidget`.
class PremiumBenefitList extends StatelessWidget {
  /// Inside a [CardGroup] the rows take the card's 16 inset and the
  /// dividers run to its edge; in the sheet they sit on the sheet padding.
  final bool inCard;
  const PremiumBenefitList({super.key, this.inCard = false});

  static const List<_Benefit> _benefits = [
    _Benefit('Template surat Premium',
        'Semua template bertanda Premium bisa dipakai.'),
    _Benefit(
        'Kop surat di surat', 'Pasang kop instansi Anda di surat yang dibuat.'),
    _Benefit('Lebih dari 4 Akun Surat',
        'Simpan data lebih banyak orang untuk dibuatkan surat.'),
    _Benefit('Tanpa iklan', 'Banner iklan tidak tampil lagi di aplikasi.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (int i = 0; i < _benefits.length; i++) ...[
          if (i > 0) RowDivider(indent: (inCard ? kGutter : 0) + 30),
          Padding(
            padding: EdgeInsets.symmetric(
                horizontal: inCard ? kGutter : 0, vertical: 12),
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
                      Text(_benefits[i].title, style: kLabel),
                      const SizedBox(height: 2),
                      Text(_benefits[i].desc,
                          style: kCaption.copyWith(color: kTextSecondary)),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _Benefit {
  final String title;
  final String desc;
  const _Benefit(this.title, this.desc);
}
