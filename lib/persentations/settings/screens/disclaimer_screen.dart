import 'package:flutter/material.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/persentations/ads/widgets/banner_ad_widget.dart';

class DisclaimerScreen extends StatefulWidget {
  const DisclaimerScreen({super.key});

  @override
  State<DisclaimerScreen> createState() => _DisclaimerScreenState();
}

class _DisclaimerScreenState extends State<DisclaimerScreen> {
  static const List<String> _paragraphs = [
    'Terator hanya membantu proses pembuatan surat sesuai kategori yang '
        'dipilih. Kami tidak bertanggung jawab atas segala hal yang '
        'berhubungan dengan legalitas atau sanksi apabila terjadi kesalahan '
        'apa pun, termasuk kesalahan yang berkaitan dengan hukum.',
    'Template surat yang kami sediakan masih memiliki kekurangan, sehingga '
        'Anda memiliki akses penuh untuk mengubah semua teks dari template '
        'surat.',
    'Dengan menggunakan aplikasi ini, Anda menyetujui disclaimer ini beserta '
        'segala ketentuannya.',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTheme.modernAppBar(
        title: 'Disclaimer',
        showBack: true,
        context: context,
      ),
      backgroundColor: kSurface,
      body: Align(
        alignment: Alignment.topCenter,
        // Keeps prose lines at a readable length on tablets.
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(kGutter, 8, kGutter, 32),
            children: [
              const Text('Ketentuan penggunaan', style: kTitleLarge),
              const SizedBox(height: 8),
              const Text(
                'Baca ketentuan ini sebelum memakai surat dari Terator.',
                style: kBody,
              ),
              const BannerAdWidget(
                margin: EdgeInsets.only(top: 20),
                placement: BannerPlacement.disclaimerPage,
              ),
              const SizedBox(height: kSectionGap),
              Container(
                padding:
                    const EdgeInsets.fromLTRB(kGutter, kGutter, kGutter, 0),
                decoration: AppTheme.cardDecoration(),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final text in _paragraphs)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Text(
                          text,
                          style: kBody.copyWith(
                              fontSize: 15, height: 1.65, color: kInk),
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
