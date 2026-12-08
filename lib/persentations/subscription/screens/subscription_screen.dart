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
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            children: [
              _buildStatusCard(state),
              const SizedBox(height: 28),
              AppTheme.sectionHeader(title: 'Isi paket Premium'),
              Container(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 2),
                decoration: AppTheme.cardDecoration(),
                child: const PremiumBenefitList(),
              ),
              if (!state.isPremium) ...[
                const SizedBox(height: 20),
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

  Widget _buildStatusCard(SubscriptionState state) {
    final isPremium = state.isPremium;
    return Container(
      padding: kPaddingCard,
      decoration: AppTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Text(
                  isPremium ? 'Premium aktif' : 'Akun gratis',
                  style: kTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (isPremium) ...[
                const SizedBox(width: 10),
                const PremiumBadge(),
              ],
            ],
          ),
          const SizedBox(height: 6),
          Text(
            isPremium
                ? 'Semua fitur di bawah ini sudah bisa Anda pakai.'
                : 'Template gratis dan fitur dasar tetap bisa dipakai tanpa '
                    'berlangganan.',
            style: kBody,
          ),
        ],
      ),
    );
  }
}
