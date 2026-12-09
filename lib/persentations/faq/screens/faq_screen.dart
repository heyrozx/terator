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
            padding: const EdgeInsets.only(top: 8, bottom: 32),
            children: [
              const BannerAdWidget(
                margin: EdgeInsets.fromLTRB(kGutter, 4, kGutter, 16),
                placement: BannerPlacement.settingPage,
              ),
              const Padding(
                padding: kPaddingPage,
                child: Text('Pertanyaan umum', style: kTitleLarge),
              ),
              const SizedBox(height: 8),
              const Padding(
                padding: kPaddingPage,
                child: Text(
                  'Jawaban untuk pertanyaan yang paling sering kami terima '
                  'tentang Terator.',
                  style: kBody,
                ),
              ),
              const SizedBox(height: kSectionGap),
              CardGroup(
                children: [
                  for (var i = 0; i < _faqs.length; i++) ...[
                    if (i > 0) const RowDivider(),
                    FaqItem(
                        title: _faqs[i].title, description: _faqs[i].answer),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Faq {
  final String title;
  final String answer;
  const _Faq(this.title, this.answer);
}

const List<_Faq> _faqs = [
  _Faq(
    'Apakah membuat surat di Terator gratis?',
    'Ya, Anda bisa membuat surat di Terator secara gratis. Untuk memakai '
        'fitur lengkap, Anda bisa berlangganan sesuai paket yang tersedia.',
  ),
  _Faq(
    'Apakah surat bisa diunduh?',
    'Bisa. Surat yang sudah dibuat bisa diunduh sebagai PDF dan dibagikan ke '
        'teman, saudara, atau keluarga.',
  ),
  _Faq(
    'Apa maksud multi akun?',
    'Anda bisa menyimpan beberapa Akun Surat, sehingga bisa membuat surat '
        'untuk beberapa orang dalam satu aplikasi.',
  ),
  _Faq(
    'Apakah saya bisa mengusulkan surat untuk dijadikan template di Terator?',
    'Bisa. Kirim surat Anda ke kami untuk dijadikan template. Buka menu '
        'Tentang aplikasi, lalu ketuk tombol Hubungi kami.',
  ),
  _Faq(
    'Berapa lama proses membuat surat?',
    'Hanya beberapa langkah: pilih template, tentukan untuk siapa suratnya, '
        'sunting seperlunya, lalu simpan.',
  ),
  _Faq(
    'Apakah template surat akan terus diperbarui?',
    'Kami terus memperbarui dan menambah template surat agar Anda lebih mudah '
        'membuat surat sesuai kebutuhan.',
  ),
  _Faq(
    'Saya sudah membeli paket Premium, tapi status di aplikasi masih gratis. '
        'Apa yang harus dilakukan?',
    'Buka Pengaturan, lalu ketuk Pulihkan pembelian. Pastikan Anda memakai '
        'akun Google Play yang sama saat membeli.\n\n'
        'Jika status masih gratis, hubungi kami lewat menu Tentang aplikasi, '
        'lalu ketuk tombol Hubungi kami.',
  ),
];
