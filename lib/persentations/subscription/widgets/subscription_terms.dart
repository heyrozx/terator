import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/styles.dart';
import 'package:url_launcher/url_launcher.dart';

const String _urlManageSubscriptions =
    'https://play.google.com/store/account/subscriptions?package=com.caraguna.terator';

/// Tautan "Lihat ketentuan langganan" yang ditampilkan sebelum pengguna membuka
/// paywall. Saat diketuk membuka modal berisi ketentuan lengkap (Kebijakan
/// Langganan Google Play). Paket Premium berupa base plan prabayar, jadi
/// modal menjelaskan masa berlaku, bahwa paket tidak diperpanjang otomatis,
/// cara memperpanjang manual, dan bahwa langganan tidak wajib.
class SubscriptionTerms extends StatelessWidget {
  const SubscriptionTerms({super.key});

  static Future<void> showDetails(BuildContext context) {
    return showDialog<void>(
      context: context,
      builder: (context) => const _SubscriptionTermsDialog(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: TextButton.icon(
        onPressed: () => showDetails(context),
        style: TextButton.styleFrom(
          foregroundColor: kPrimary,
          minimumSize: const Size(48, 48),
          padding: const EdgeInsets.symmetric(horizontal: 12),
        ),
        icon: const Icon(LucideIcons.info, size: 16),
        label: const Text(
          'Lihat ketentuan langganan',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            decoration: TextDecoration.underline,
            decorationColor: kPrimary,
          ),
        ),
      ),
    );
  }
}

/// Isi modal ketentuan langganan.
class _SubscriptionTermsDialog extends StatelessWidget {
  const _SubscriptionTermsDialog();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: kCardWhite,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kRadiusLg),
      ),
      title: const Text(
        'Ketentuan langganan',
        style: kSectionTitle,
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _term(
              'Paket Premium dibayar di muka (prabayar) sekali melalui akun '
              'Google Play Anda. Paket Bulanan berlaku 1 bulan dan Paket '
              'Tahunan berlaku 12 bulan. Harga setiap paket ditampilkan '
              'sebelum Anda membayar.',
            ),
            _term(
              'Paket tidak diperpanjang otomatis dan tidak ada tagihan '
              'berulang. Akses Premium berakhir di akhir masa berlaku, '
              'sehingga tidak perlu dibatalkan.',
            ),
            _term(
              'Untuk melanjutkan Premium, perpanjang paket secara manual '
              'melalui aplikasi ini atau Google Play Store › Profil › '
              'Pembayaran & langganan › Langganan.',
            ),
            _term(
              'Langganan tidak wajib. Template surat gratis dan fitur dasar '
              'tetap dapat digunakan tanpa berlangganan.',
            ),
            TextButton.icon(
              onPressed: () => launchUrl(
                Uri.parse(_urlManageSubscriptions),
                mode: LaunchMode.externalApplication,
              ),
              style: TextButton.styleFrom(
                foregroundColor: kPrimary,
                minimumSize: const Size(48, 48),
                padding: EdgeInsets.zero,
                alignment: Alignment.centerLeft,
              ),
              icon: const Icon(LucideIcons.externalLink, size: 14),
              label: const Text(
                'Kelola langganan di Google Play',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  decoration: TextDecoration.underline,
                  decorationColor: kPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          style: TextButton.styleFrom(foregroundColor: kPrimary),
          child: const Text(
            'Tutup',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
      ],
    );
  }

  static Widget _term(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('•  ', style: kBody),
          Expanded(child: Text(text, style: kBody.copyWith(fontSize: 13))),
        ],
      ),
    );
  }
}
