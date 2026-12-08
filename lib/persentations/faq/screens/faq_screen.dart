import 'package:flutter/material.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/persentations/ads/widgets/banner_ad_widget.dart';
import 'package:terator/persentations/faq/screens/faq_item.dart';

class FaqScreen extends StatefulWidget {
  const FaqScreen({super.key});

  @override
  State<FaqScreen> createState() => _FaqScreenState();
}

class _FaqScreenState extends State<FaqScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTheme.modernAppBar(
        title: 'FAQ',
        showBack: true,
        context: context,
      ),
      backgroundColor: kSurface,
      body: Align(
        alignment: Alignment.topCenter,
        // Keeps answers at a readable line length on tablets.
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            children: [
              BannerAdWidget(
                margin: const EdgeInsets.only(left: 15, right: 15, bottom: 15),
                placement: BannerPlacement.settingPage,
              ),
              const Text('Pertanyaan umum', style: kTitle),
              const SizedBox(height: 6),
              const Text(
                'Jawaban untuk pertanyaan yang paling sering kami terima '
                'tentang Terator.',
                style: kBody,
              ),
              const SizedBox(height: 20),
              const FaqItem(
                title: 'Apakah membuat surat di Terator gratis?',
                description:
                    'Ya, Anda bisa membuat surat di Terator secara gratis. '
                    'Untuk memakai fitur lengkap, Anda bisa berlangganan '
                    'sesuai paket yang tersedia.',
              ),
              const FaqItem(
                title: 'Apakah surat bisa diunduh?',
                description:
                    'Bisa. Surat yang sudah dibuat bisa diunduh sebagai PDF '
                    'dan dibagikan ke teman, saudara, atau keluarga.',
              ),
              const FaqItem(
                title: 'Apa maksud multi akun?',
                description:
                    'Anda bisa menyimpan beberapa Akun Surat, sehingga bisa '
                    'membuat surat untuk beberapa orang dalam satu aplikasi.',
              ),
              const FaqItem(
                title: 'Apakah saya bisa mengusulkan surat untuk dijadikan '
                    'template di Terator?',
                description:
                    'Bisa. Kirim surat Anda ke kami untuk dijadikan template. '
                    'Buka menu Tentang aplikasi, lalu ketuk tombol Hubungi '
                    'kami.',
              ),
              const FaqItem(
                title: 'Berapa lama proses membuat surat?',
                description:
                    'Hanya beberapa langkah: pilih template, tentukan untuk '
                    'siapa suratnya, sunting seperlunya, lalu simpan.',
              ),
              const FaqItem(
                title: 'Apakah template surat akan terus diperbarui?',
                description:
                    'Kami terus memperbarui dan menambah template surat agar '
                    'Anda lebih mudah membuat surat sesuai kebutuhan.',
              ),
              const FaqItem(
                title:
                    'Saya sudah membeli paket Premium, tapi status di aplikasi '
                    'masih gratis. Apa yang harus dilakukan?',
                description:
                    'Buka Pengaturan, lalu ketuk Pulihkan pembelian. Pastikan '
                    'Anda memakai akun Google Play yang sama saat membeli.\n\n'
                    'Jika status masih gratis, hubungi kami lewat menu Tentang '
                    'aplikasi, lalu ketuk tombol Hubungi kami.',
              ),
            ],
          ),
        ),
      ),
    );
  }
}
