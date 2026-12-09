import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_native_html_to_pdf/flutter_native_html_to_pdf.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path_provider/path_provider.dart';
import 'package:terator/core/platform/html_preview.dart';
import 'package:terator/core/styles.dart';

class LetterPreviewScreen extends StatefulWidget {
  final String htmlContent;
  final String title;

  const LetterPreviewScreen({
    super.key,
    required this.htmlContent,
    required this.title,
  });

  @override
  State<LetterPreviewScreen> createState() => _LetterPreviewScreenState();
}

class _LetterPreviewScreenState extends State<LetterPreviewScreen> {
  bool _isLoading = true;
  File? _pdfFile;
  Uint8List? _pdfBytes;

  @override
  void initState() {
    super.initState();
    // Web has no native PDF renderer, so the HTML is shown directly instead.
    if (kIsWeb) {
      _isLoading = false;
      return;
    }
    _generatePdf();
  }

  Future<void> _generatePdf() async {
    try {
      final tempDir = await getTemporaryDirectory();
      final html =
          '<div style="margin: 105px 90px">${widget.htmlContent}</div>';
      final timestamp = DateTime.now().millisecondsSinceEpoch;

      final generatedPdf = await HtmlToPdfConverter().convertHtmlToPdf(
        html: html,
        targetDirectory: tempDir.path,
        targetName: 'preview_$timestamp',
      );

      final bytes = await generatedPdf.readAsBytes();

      if (mounted) {
        setState(() {
          _pdfFile = generatedPdf;
          _pdfBytes = bytes;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (kDebugMode) print('Preview error: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    if (_pdfFile != null && _pdfFile!.existsSync()) {
      _pdfFile!.delete().catchError((_) => _pdfFile!);
    }
    super.dispose();
  }

  void _retry() {
    setState(() => _isLoading = true);
    _generatePdf();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTheme.modernAppBar(
        title: widget.title,
        showBack: true,
        context: context,
      ),
      backgroundColor: kSurface,
      body: _isLoading
          ? const _PreviewLoading()
          : kIsWeb
              ? _paperSheet(HtmlPreview(
                  html:
                      '<div style="margin: 105px 90px">${widget.htmlContent}</div>'))
              : _pdfBytes == null
                  ? Center(
                      child: SingleChildScrollView(
                        child: EmptyState(
                          icon: LucideIcons.fileX,
                          iconColor: kError,
                          title: 'Pratinjau gagal dibuat',
                          message:
                              'Surat belum bisa diubah menjadi PDF. Coba buat ulang pratinjau.',
                          actionLabel: 'Coba lagi',
                          onAction: _retry,
                        ),
                      ),
                    )
                  : _buildPdfViewer(),
    );
  }

  Widget _paperSheet(Widget child) {
    return _PaperSheet(child: child);
  }

  Widget _buildPdfViewer() {
    // PDFView draws each page as white paper; the transparent background
    // lets the kSurface "desk" show around the pages.
    return PDFView(
      filePath: _pdfFile?.path,
      enableSwipe: true,
      swipeHorizontal: true,
      autoSpacing: false,
      pageFling: false,
      backgroundColor: Colors.transparent,
    );
  }
}

/// White A4-proportioned sheet lying on the paper canvas, with the margin
/// of a desk around it.
class _PaperSheet extends StatelessWidget {
  final Widget child;

  /// A4 proportions for the loading sheet. The web preview fills the height
  /// instead, since the iframe scrolls a letter of any length.
  final bool a4;
  const _PaperSheet({required this.child, this.a4 = false});

  @override
  Widget build(BuildContext context) {
    final sheet = DecoratedBox(
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(kRadiusPaper),
        boxShadow: kShadowPaper,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(kRadiusPaper),
        child: child,
      ),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(kGutter, 12, kGutter, kGutter),
      child: a4
          ? Center(child: AspectRatio(aspectRatio: 1 / 1.414, child: sheet))
          : sheet,
    );
  }
}

/// The sheet the PDF will appear on, with placeholder lines, so the screen
/// keeps its shape while the PDF is generated.
class _PreviewLoading extends StatelessWidget {
  const _PreviewLoading();

  @override
  Widget build(BuildContext context) {
    const widths = [0.9, 1.0, 0.95, 0.6, 1.0, 0.85, 0.92, 0.5];
    return Column(
      children: [
        Expanded(
          child: _PaperSheet(
            a4: true,
            child: SingleChildScrollView(
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(28, 32, 28, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(child: SkeletonBox(width: 140, height: 12)),
                  const SizedBox(height: 28),
                  for (final w in widths)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: FractionallySizedBox(
                        widthFactor: w,
                        child: const SkeletonBox(height: 8, radius: 2),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.only(bottom: 24),
          child: Text('Menyiapkan pratinjau surat', style: kCaption),
        ),
      ],
    );
  }
}
