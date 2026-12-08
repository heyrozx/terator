import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/persentations/ads/widgets/banner_ad_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  String nexadream = 'https://nexadream.id';
  Future<void> _launchUrl(String url) async {
    if (!await launchUrl(Uri.parse(url),
        mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTheme.modernAppBar(
        title: 'Tentang aplikasi',
        showBack: true,
        context: context,
      ),
      backgroundColor: kSurface,
      body: Align(
        alignment: Alignment.topCenter,
        // Keeps prose lines at a readable length on tablets.
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(kGutter, 12, kGutter, 24),
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/img/terator_mark.png',
                    width: 56,
                    height: 56,
                    semanticLabel: 'Logo Terator',
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Terator',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w800,
                            color: kInk,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 2),
                        FutureBuilder<PackageInfo>(
                          future: PackageInfo.fromPlatform(),
                          builder: (context, snapshot) => Text(
                            snapshot.hasData
                                ? 'Template Surat Generator · versi '
                                    '${snapshot.data!.version}'
                                : 'Template Surat Generator',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: kCaption.copyWith(fontFeatures: const [
                              FontFeature.tabularFigures()
                            ]),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const BannerAdWidget(
                margin: EdgeInsets.only(top: 16),
                placement: BannerPlacement.aboutPage,
              ),
              const SizedBox(height: kGutter),
              const Text(
                'Terator membantu Anda membuat surat resmi berbahasa Indonesia '
                'dari template, seperti surat izin sakit, surat lamaran '
                'pekerjaan atau surat keterangan domisili. Pilih template, '
                'pilih Akun Surat yang berisi data diri, sunting isinya, lalu '
                'simpan sebagai PDF.',
                style: kBody,
              ),
              const SizedBox(height: kSectionGap),
              const Text('Yang bisa Anda lakukan', style: kSectionTitle),
              const SizedBox(height: kGap),
              Container(
                padding: const EdgeInsets.symmetric(vertical: 4),
                decoration: AppTheme.cardDecoration(radius: 14),
                child: Column(
                  children: [
                    _featureItem(
                      icon: LucideIcons.signature,
                      title: 'Tanda tangan digital',
                      desc:
                          'Simpan tanda tangan di Akun Surat dan tempelkan ke '
                          'surat.',
                    ),
                    _featureItem(
                      icon: LucideIcons.users,
                      title: 'Beberapa Akun Surat',
                      desc:
                          'Buat surat untuk orang lain tanpa mengetik ulang data '
                          'mereka.',
                    ),
                    _featureItem(
                      icon: LucideIcons.share2,
                      title: 'Simpan dan bagikan',
                      desc: 'Unduh surat sebagai PDF lalu kirim ke siapa saja.',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: kSectionGap),
              const Text('Dibuat oleh', style: kCaption),
              const SizedBox(height: 4),
              InkWell(
                onTap: () => _launchUrl(nexadream),
                borderRadius: BorderRadius.circular(kRadiusSm),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 13),
                  child: Text(
                    'PT Nexadream Inovasi Digital',
                    style: TextStyle(
                      color: kPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: kGap),
              AppTheme.secondaryButton(
                label: 'Hubungi kami',
                icon: LucideIcons.mail,
                onTap: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _featureItem({
    required IconData icon,
    required String title,
    required String desc,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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
              children: [
                Text(title, style: kLabel.copyWith(fontSize: 14)),
                const SizedBox(height: 2),
                Text(desc, style: kCaption.copyWith(fontSize: 13)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
