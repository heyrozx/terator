import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/persentations/subscription/cubit/subscription_cubit.dart';
import 'package:terator/persentations/subscription/widgets/premium_gate.dart';
import 'package:terator/persentations/subscription/widgets/subscription_terms.dart';
import 'package:terator/utils/custom_snackbar.dart';

class SubscriptionScreen extends StatelessWidget {
  const SubscriptionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTheme.modernAppBar(
        title: 'Langganan',
        showBack: true,
        context: context,
      ),
      backgroundColor: kSurface,
      body: BlocBuilder<SubscriptionCubit, SubscriptionState>(
        builder: (context, state) {
          return ListView(
            padding: const EdgeInsets.fromLTRB(kGutter, 8, kGutter, 24),
            children: [
              _buildStatus(state),
              const SizedBox(height: kSectionGap),
              // The one coloured block on the screen: what Premium adds.
              Container(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                decoration: BoxDecoration(
                  color: kPremiumSoft,
                  borderRadius: BorderRadius.circular(kRadiusLg),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('ISI PAKET PREMIUM',
                        style: kOverline.copyWith(color: kPremiumText)),
                    const SizedBox(height: 2),
                    const PremiumBenefitList(divided: false),
                  ],
                ),
              ),
              if (!state.isPremium) ...[
                const SizedBox(height: 12),
                const SubscriptionTerms(),
                const SizedBox(height: 8),
                AppTheme.primaryButton(
                  label: 'Lihat paket Premium',
                  icon: LucideIcons.crown,
                  onTap: () {
                    context.read<SubscriptionCubit>().showPaywall();
                  },
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: double.infinity,
                  child: TextButton.icon(
                    style: TextButton.styleFrom(
                      foregroundColor: kTextSecondary,
                      minimumSize: const Size(48, 48),
                    ),
                    onPressed: () async {
                      final cubit = context.read<SubscriptionCubit>();
                      final result = await cubit.restorePurchases();
                      if (context.mounted) {
                        CustomSnackbar.show(context,
                            type: result
                                ? SnackbarType.success
                                : SnackbarType.warning,
                            message: result
                                ? 'Pembelian dipulihkan, Premium aktif'
                                : 'Pembelian Premium tidak ditemukan. '
                                    'Pastikan Anda memakai akun Google Play '
                                    'yang sama saat membeli.');
                      }
                    },
                    icon: const Icon(LucideIcons.rotateCcw, size: 18),
                    label: const Text(
                      'Pulihkan pembelian',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _buildStatus(SubscriptionState state) {
    final isPremium = state.isPremium;
    return PremiumHeader(
      title: isPremium ? 'Premium aktif' : 'Akun gratis',
      subtitle: isPremium
          ? 'Semua fitur di bawah ini sudah bisa Anda pakai.'
          : 'Template gratis dan fitur dasar tetap bisa dipakai tanpa '
              'berlangganan.',
      trailing: isPremium ? const PremiumBadge() : null,
    );
  }
}
