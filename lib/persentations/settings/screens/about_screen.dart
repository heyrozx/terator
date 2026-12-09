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

  // The list is already inset by the gutter, so headers only add Fluent's
  // 4px text offset.
  static const EdgeInsets _header = EdgeInsets.fromLTRB(4, kSectionGap, 0, 8);
  static const double _dividerIndent = kGutter + 20 + 16;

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
              Container(
                padding: const EdgeInsets.all(kGutter),
                decoration: AppTheme.cardDecoration(),
                child: Text(
                  'Terator membantu Anda membuat surat resmi berbahasa '
                  'Indonesia dari template, seperti surat izin sakit, surat '
                  'lamaran pekerjaan atau surat keterangan domisili. Pilih '
                  'template, pilih Akun Surat yang berisi data diri, sunting '
                  'isinya, lalu simpan sebagai PDF.',
                  style: _prose,
                ),
              ),
              AppTheme.overline('Yang bisa Anda lakukan', padding: _header),
              CardGroup(
                margin: EdgeInsets.zero,
                children: [
                  PlainRow(
                    leading: _icon(LucideIcons.signature),
                    title: 'Tanda tangan digital',
                    subtitle: 'Simpan tanda tangan di Akun Surat dan '
                        'tempelkan ke surat.',
                  ),
                  const RowDivider(indent: _dividerIndent),
                  PlainRow(
                    leading: _icon(LucideIcons.users),
                    title: 'Beberapa Akun Surat',
                    subtitle: 'Buat surat untuk orang lain tanpa mengetik '
                        'ulang data mereka.',
                  ),
                  const RowDivider(indent: _dividerIndent),
                  PlainRow(
                    leading: _icon(LucideIcons.fileDown),
                    title: 'Simpan dan bagikan',
                    subtitle:
                        'Unduh surat sebagai PDF lalu kirim ke siapa saja.',
                  ),
                ],
              ),
              AppTheme.overline('Dibuat oleh', padding: _header),
              CardGroup(
                margin: EdgeInsets.zero,
                children: [
                  PlainRow(
                    leading: _icon(LucideIcons.building2),
                    title: 'PT Nexadream Inovasi Digital',
                    subtitle: 'nexadream.id',
                    trailing: const Icon(LucideIcons.externalLink,
                        color: kTextMuted, size: 18),
                    onTap: () => _launchUrl(nexadream),
                  ),
                ],
              ),
              const SizedBox(height: kSectionGap),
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

  static Widget _icon(IconData icon) => Icon(icon, size: 20, color: kPrimary);
}
