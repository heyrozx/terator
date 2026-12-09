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

  static final TextStyle _prose = kBody.copyWith(fontSize: 15, height: 1.6);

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
          constraints: const BoxConstraints(maxWidth: 600),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(kGutter, 8, kGutter, 32),
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/img/terator_mark.png',
                    width: 48,
                    height: 48,
                    semanticLabel: 'Logo Terator',
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Terator', style: kTitleLarge),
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
                margin: EdgeInsets.only(top: 20),
                placement: BannerPlacement.aboutPage,
              ),
              const SizedBox(height: kSectionGap),
              Text(
                'Terator membantu Anda membuat surat resmi berbahasa Indonesia '
                'dari template, seperti surat izin sakit, surat lamaran '
                'pekerjaan atau surat keterangan domisili. Pilih template, '
                'pilih Akun Surat yang berisi data diri, sunting isinya, lalu '
                'simpan sebagai PDF.',
                style: _prose,
              ),
              const SizedBox(height: kSectionGap + 4),
              const Text('Yang bisa Anda lakukan', style: kTitle),
              const SizedBox(height: 12),
              _feature(
                title: 'Tanda tangan digital',
                desc: 'Simpan tanda tangan di Akun Surat dan tempelkan ke '
                    'surat.',
              ),
              _feature(
                title: 'Beberapa Akun Surat',
                desc: 'Buat surat untuk orang lain tanpa mengetik ulang data '
                    'mereka.',
              ),
              _feature(
                title: 'Simpan dan bagikan',
                desc: 'Unduh surat sebagai PDF lalu kirim ke siapa saja.',
              ),
              const SizedBox(height: kSectionGap),
              const Divider(height: 1, thickness: 1, color: kBorder),
              const SizedBox(height: kSectionGap),
              const Text('Dibuat oleh', style: kCaption),
              InkWell(
                onTap: () => _launchUrl(nexadream),
                borderRadius: BorderRadius.circular(kRadiusSm),
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    'PT Nexadream Inovasi Digital',
                    style: TextStyle(
                      color: kPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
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

  /// A short run-in paragraph: bold lead, then the description.
  Widget _feature({required String title, required String desc}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: '$title. ',
              style: const TextStyle(color: kInk, fontWeight: FontWeight.w600),
            ),
            TextSpan(text: desc),
          ],
        ),
        style: _prose,
      ),
    );
  }
}
