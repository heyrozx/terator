import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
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
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
            children: [
              Row(
                children: [
                  Image.asset('assets/img/terator_logo.png', height: 48),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Terator', style: kTitle),
                        SizedBox(height: 2),
                        Text('Template Surat Generator', style: kCaption),
                      ],
                    ),
                  ),
                ],
              ),
              const BannerAdWidget(
                margin: EdgeInsets.only(top: 16),
                placement: BannerPlacement.aboutPage,
              ),
              const SizedBox(height: 20),
              const Text(
                'Terator membantu Anda membuat surat resmi berbahasa Indonesia '
                'dari template, seperti surat izin sakit, surat lamaran '
                'pekerjaan atau surat keterangan domisili. Pilih template, '
                'pilih Akun Surat yang berisi data diri, sunting isinya, lalu '
                'simpan sebagai PDF.',
                style: kBody,
              ),
              const SizedBox(height: 24),
              const Text('Yang bisa Anda lakukan', style: kSectionTitle),
              const SizedBox(height: 12),
              _featureItem(
                icon: LucideIcons.signature,
                title: 'Tanda tangan digital',
                desc: 'Simpan tanda tangan di Akun Surat dan tempelkan ke '
                    'surat.',
              ),
              _featureItem(
                icon: LucideIcons.users,
                title: 'Beberapa Akun Surat',
                desc: 'Buat surat untuk orang lain tanpa mengetik ulang data '
                    'mereka.',
              ),
              _featureItem(
                icon: LucideIcons.share2,
                title: 'Simpan dan bagikan',
                desc: 'Unduh surat sebagai PDF lalu kirim ke siapa saja.',
              ),
              const SizedBox(height: 12),
              const Divider(height: 1, color: kBorder),
              const SizedBox(height: 20),
              const Text('Dibuat oleh', style: kCaption),
              const SizedBox(height: 4),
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
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 12),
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
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Icon(icon, color: kTextSecondary, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: kLabel),
                const SizedBox(height: 2),
                Text(desc, style: kBody),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
