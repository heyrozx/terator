// ignore_for_file: use_build_context_synchronously

import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_file_saver/flutter_file_saver.dart';
import 'package:flutter_native_html_to_pdf/flutter_native_html_to_pdf.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:html_editor_enhanced/html_editor.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:path_provider/path_provider.dart';
import 'package:terator/core/date_setting.dart';
import 'package:terator/core/generator.dart';
import 'package:terator/core/loading_overlay.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/data/letter_data.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/persentations/navbar.dart';
import 'package:terator/persentations/subscription/cubit/subscription_cubit.dart';
import 'package:terator/repositories/kop_surat_repository.dart';
import 'package:terator/repositories/letter_repository.dart';
import 'package:terator/utils/custom_snackbar.dart';

class LetterEditorScreen extends StatefulWidget {
  final AccountModel account;
  final String keyLetter;
  final String title;
  final bool withSignature;
  final Map<String, String> vars;
  const LetterEditorScreen(
      {super.key,
      required this.account,
      required this.keyLetter,
      required this.withSignature,
      required this.title,
      this.vars = const {}});

  @override
  State<LetterEditorScreen> createState() => _LetterEditorScreenState();
}

class _LetterEditorScreenState extends State<LetterEditorScreen> {
  final LetterRepository _letterRepo = LetterRepository();
  final HtmlEditorController controller = HtmlEditorController();
  final _titleController = TextEditingController();

  bool withSignature = false;

  void convert(String htmlData, String name) async {
    try {
      LoadingOverlay.show(context);
      // Web is dev-only: no native PDF export, just save the HTML.
      if (!kIsWeb) {
        var targetPath = await _localPath;
        var targetFileName = name;
        var html = '<div style="margin: 105px 90px">$htmlData</div>';

        File generatedPdfFile = await HtmlToPdfConverter().convertHtmlToPdf(
            html: html,
            targetDirectory: targetPath!,
            targetName: targetFileName);

        await FlutterFileSaver().writeFileAsBytes(
          fileName: "$targetFileName - ${getRandomString(5).toUpperCase()}.pdf",
          bytes: await generatedPdfFile.readAsBytes(),
        );
      }

      await store(htmlData);
      LoadingOverlay.hide();

      Navigator.pushAndRemoveUntil<void>(
        context,
        MaterialPageRoute<void>(
            builder: (BuildContext context) => const Navbar(
                  selectedIndex: 1,
                )),
        ModalRoute.withName('/account-screen'),
      );

      CustomSnackbar.show(context,
          type: SnackbarType.success, message: "Surat tersimpan");
    } catch (e) {
      if (kDebugMode) print('error $e');
      LoadingOverlay.hide();
      if (!mounted) return;
      CustomSnackbar.show(context,
          type: SnackbarType.failure,
          message:
              "Surat gagal disimpan. Isi editor masih ada, coba simpan lagi.");
    }
  }

  Future store(String html) async {
    final response = await _letterRepo.insert({
      "account_id": widget.account.id,
      "name": widget.title,
      "title": _titleController.text,
      "html": html,
      "with_signature": withSignature ? 1 : 0,
      "created_at": DateSetting.timestamp(),
      "updated_at": DateSetting.timestamp()
    });
    if (kDebugMode) print("Responsee $response");
  }

  Future<String?> get _localPath async {
    Directory? directory;
    try {
      if (Platform.isIOS) {
        directory = await getApplicationSupportDirectory();
      } else {
        directory = await getTemporaryDirectory();
      }
    } catch (err) {
      if (kDebugMode) print("Can-not get download folder path");
    }
    return directory?.path;
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    LoadingOverlay.hide();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kSurface,
      appBar: AppTheme.modernAppBar(
        title: widget.title,
        showBack: true,
        context: context,
      ),
      // Editor sized to the space left between app bar and save bar, so
      // nothing overlaps it: on web the editor is an iframe that swallows
      // clicks on Flutter widgets drawn above it.
      body: LayoutBuilder(
        builder: (context, constraints) => HtmlEditor(
          controller: controller,
          callbacks: Callbacks(onInit: () async {
            String text = LetterData.html(widget.keyLetter,
                account: widget.account,
                vars: widget.vars,
                image: widget.withSignature
                    ? "<img style='width:100%;' src='data:image/png;base64,${widget.account.signatureImage}'>"
                    : null);
            final kop = await KopSuratRepository().htmlForLetter(
              widget.keyLetter,
              isPremium: context.read<SubscriptionCubit>().state.isPremium,
            );
            controller.setText("$kop$text<br><br><br>");
          }),
          htmlToolbarOptions: const HtmlToolbarOptions(
            defaultToolbarButtons: [
              FontSettingButtons(fontName: false),
              FontButtons(),
              ColorButtons(),
              ListButtons(listStyles: false),
              ParagraphButtons(
                  textDirection: false, lineHeight: false, caseConverter: false)
            ],
            buttonColor: kInk,
            buttonSelectedColor: kPrimary,
            buttonFillColor: kPrimarySoft,
            buttonBorderRadius: BorderRadius.all(Radius.circular(kRadiusSm)),
            dropdownBackgroundColor: kCardWhite,
            dropdownIconColor: kTextMuted,
            textStyle:
                TextStyle(fontFamily: kFontFamily, color: kInk, fontSize: 14),
            separatorWidget: VerticalDivider(
                indent: 6, endIndent: 6, width: 12, color: kBorder),
          ),
          htmlEditorOptions: const HtmlEditorOptions(
            hint: "Tulis isi surat di sini",
            // The Scaffold already shrinks the body above the keyboard; the
            // package's own keyboard resize would shrink it a second time.
            adjustHeightForKeyboard: false,
          ),
          // The editing area is the sheet itself: white, no frame.
          otherOptions: OtherOptions(
            height: constraints.maxHeight,
            decoration: const BoxDecoration(color: kCardWhite),
          ),
        ),
      ),
      bottomNavigationBar: DecoratedBox(
        decoration: const BoxDecoration(
          color: kCardWhite,
          border: Border(top: BorderSide(color: kBorder)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: kGutter, vertical: 12),
            child: AppTheme.primaryButton(
              label: 'Simpan surat',
              icon: LucideIcons.save,
              onTap: _showSubmitModal,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _showSubmitModal() async {
    // On web the editor iframe keeps keyboard focus, which leaves the
    // file-name field unusable; disable it while the sheet is open.
    if (kIsWeb) controller.disable();
    await AppTheme.showModernBottomSheet(
      context: context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Simpan surat', style: kTitle),
                    SizedBox(height: 4),
                    Text(
                      'Surat disimpan ke File Saya dan diunduh sebagai PDF.',
                      style: kBody,
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: 'Tutup',
                icon: const Icon(LucideIcons.x, color: kTextMuted, size: 22),
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
          const SizedBox(height: kGutter),
          TextFormField(
            controller: _titleController,
            textCapitalization: TextCapitalization.sentences,
            decoration: AppTheme.inputDecoration(
              label: 'Nama file',
              hint: 'Contoh: Surat izin sakit Budi',
              // A white field would vanish on the white sheet.
            ).copyWith(fillColor: kSurface),
          ),
          const SizedBox(height: kGutter),
          AppTheme.primaryButton(
            label: 'Simpan dan unduh PDF',
            icon: LucideIcons.fileDown,
            onTap: () async {
              if (_titleController.text == '') {
                Fluttertoast.showToast(msg: "Isi nama file dulu");
                return;
              }
              Navigator.pop(context);

              String data = await controller.getText();
              convert(data, _titleController.text);
            },
          ),
        ],
      ),
    );
    if (kIsWeb) controller.enable();
  }
}
