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
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(kRadiusPaper),
          border: Border.all(color: kBorder),
          boxShadow: kShadowPaper,
        ),
        clipBehavior: Clip.antiAlias,
        child: child,
      ),
    );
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

class _PreviewLoading extends StatelessWidget {
  const _PreviewLoading();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 28,
            height: 28,
            child: CircularProgressIndicator(strokeWidth: 2.5, color: kPrimary),
          ),
          SizedBox(height: 16),
          Text('Menyiapkan pratinjau surat', style: kBody),
        ],
      ),
    );
  }
}
