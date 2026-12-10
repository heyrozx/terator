// ignore_for_file: use_build_context_synchronously

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_signature_view/flutter_signature_view.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/date_setting.dart';
import 'package:terator/core/loading_overlay.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/persentations/ads/widgets/banner_ad_widget.dart';
import 'package:terator/repositories/account_repository.dart';
import 'package:terator/utils/custom_snackbar.dart';

class AccountUpdateScreen extends StatefulWidget {
  final AccountModel account;
  const AccountUpdateScreen({super.key, required this.account});

  @override
  State<AccountUpdateScreen> createState() => _AccountUpdateScreenState();
}

class _AccountUpdateScreenState extends State<AccountUpdateScreen>
    with TickerProviderStateMixin {
  final AccountRepository _accountRepo = AccountRepository();
  final _formKey = GlobalKey<FormState>();
  late final TabController _tabController;
  bool isReloadBack = false;
  String? signatureText;

  Color penColor = Colors.black;
  StrokeCap strokeCap = StrokeCap.round;

  /// Pen widths offered on the signature tab (label, width).
  static const List<(String, double)> _penWidths = [
    ('Tipis', 3),
    ('Sedang', 5),
    ('Tebal', 8),
  ];
  double _penWidth = 5;

  final _nameController = TextEditingController();
  final _parentNameController = TextEditingController();
  final _placeAndDateOfBirthController = TextEditingController();
  final _genderController = TextEditingController();
  final _religionController = TextEditingController();
  final _educationNumberController = TextEditingController();
  final _educationFacultyController = TextEditingController();
  final _educationStudyProgramController = TextEditingController();
  final _educationAddressController = TextEditingController();
  final _lastEducationController = TextEditingController();
  final _educationClassController = TextEditingController();
  final _educationInstitutionController = TextEditingController();
  final _heightOrWeightController = TextEditingController();
  final _telephoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _maritalStatusController = TextEditingController();
  final _positionController = TextEditingController();
  final _addressController = TextEditingController();
  final _letterCityWrittenController = TextEditingController();

  Future submit() async {
    final invalidTab = _firstInvalidTab();
    if (invalidTab != null) {
      if (_tabController.index != invalidTab) {
        _tabController.animateTo(invalidTab);
        await Future.delayed(const Duration(milliseconds: 300));
      }
      _formKey.currentState?.validate();
      CustomSnackbar.show(context,
          type: SnackbarType.warning,
          message:
              'Ada isian wajib yang masih kosong. Lengkapi kolom bertanda *.');
      return;
    }
    if (!_formKey.currentState!.validate()) {
      CustomSnackbar.show(context,
          type: SnackbarType.warning,
          message:
              'Ada isian wajib yang masih kosong. Lengkapi kolom bertanda *.');
      return;
    }

    LoadingOverlay.show(context);
    String? image;

    if (!_signatureView.isEmpty) {
      Uint8List? data = await _signatureView.exportBytes();
      String base64Image = base64.encode(data!);
      image = base64Image;
    }
    await _accountRepo.update({
      "id": widget.account.id,
      "name": _nameController.text,
      "parent_name": _parentNameController.text,
      "place_and_date_of_birth": _placeAndDateOfBirthController.text,
      "gender": _genderController.text,
      "religion": _religionController.text,
      "last_education": _lastEducationController.text,
      "education_class": _educationClassController.text,
      "education_number": _educationNumberController.text,
      "education_faculty": _educationFacultyController.text,
      "education_study_program": _educationStudyProgramController.text,
      "education_address": _educationAddressController.text,
      "education_institution": _educationInstitutionController.text,
      "height_or_weight": _heightOrWeightController.text,
      "telephone": _telephoneController.text,
      "email": _emailController.text,
      "marital_status": _maritalStatusController.text,
      "position": _positionController.text,
      "address": _addressController.text,
      "signature_image": image ??
          (signatureText != null ? widget.account.signatureImage : null),
      "letter_city_written": _letterCityWrittenController.text,
      "updated_at": DateSetting.timestamp()
    });

    LoadingOverlay.hide();
    isReloadBack = true;
    Navigator.pop(context, isReloadBack);
    CustomSnackbar.show(context,
        type: SnackbarType.success, message: "Perubahan akun tersimpan");
  }

  int? _firstInvalidTab() {
    final requiredByTab = <List<TextEditingController>>[
      [_nameController, _placeAndDateOfBirthController, _genderController],
      <TextEditingController>[],
      [_telephoneController, _letterCityWrittenController],
      <TextEditingController>[],
    ];
    for (int i = 0; i < requiredByTab.length; i++) {
      for (final c in requiredByTab[i]) {
        if (c.text.trim().isEmpty) {
          return i;
        }
      }
    }
    return null;
  }

  void initData() {
    _nameController.text = widget.account.name ?? '';
    _parentNameController.text = widget.account.parentName ?? '';
    _placeAndDateOfBirthController.text =
        widget.account.placeAndDateOfBirth ?? '';
    _genderController.text = widget.account.gender ?? '';
    _religionController.text = widget.account.religion ?? '';
    _lastEducationController.text = widget.account.lastEducation ?? '';
    _educationNumberController.text = widget.account.educationNumber ?? '';
    _educationClassController.text = widget.account.educationClass ?? '';
    _educationFacultyController.text = widget.account.educationFaculty ?? '';
    _educationStudyProgramController.text =
        widget.account.educationStudyProgram ?? '';
    _educationAddressController.text = widget.account.educationAddress ?? '';
    _educationInstitutionController.text =
        widget.account.educationInstitution ?? '';
    _heightOrWeightController.text = widget.account.heightOrWeight ?? '';
    _telephoneController.text = widget.account.telephone ?? '';
    _emailController.text = widget.account.email ?? '';
    _maritalStatusController.text = widget.account.maritalStatus ?? '';
    _positionController.text = widget.account.position ?? '';
    _addressController.text = widget.account.address ?? '';
    _letterCityWrittenController.text = widget.account.letterCityWritten ?? '';
  }

  late SignatureView _signatureView;

  void refreshCanvas({String? data}) {
    _signatureView = SignatureView(
      data: data,
      backgroundColor: Colors.transparent,
      penStyle: Paint()
        ..color = penColor
        ..strokeCap = strokeCap
        ..strokeWidth = _penWidth,
    );
  }

  /// The pen width applies to the whole canvas, so a new canvas is built
  /// with the strokes drawn so far, redrawn at the new width.
  void _changePenWidth(double width) {
    if (width == _penWidth) return;
    final strokes = _signatureView.isEmpty
        ? null
        : _signatureView.exportListOffsetToString();
    setState(() {
      _penWidth = width;
      refreshCanvas(data: strokes);
    });
  }

  Future<void> _delete() async {
    final confirmed = await _confirmSheet(
      title: 'Hapus akun ini?',
      message: 'Akun "${widget.account.name}" akan dihapus. Surat yang sudah '
          'tersimpan tidak ikut terhapus.',
      confirmLabel: 'Hapus akun',
    );
    if (confirmed != true || !mounted) return;
    LoadingOverlay.show(context);
    await _accountRepo.delete(widget.account.id!);
    LoadingOverlay.hide();
    if (!mounted) return;
    Navigator.pop(context, true);
    CustomSnackbar.show(context,
        type: SnackbarType.success, message: 'Akun dihapus');
  }

  Future<bool?> _confirmSheet({
    required String title,
    required String message,
    required String confirmLabel,
  }) {
    return AppTheme.showModernBottomSheet<bool>(
      context: context,
      child: Builder(
        builder: (sheetContext) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(title, style: kSectionTitle),
            const SizedBox(height: 8),
            Text(message, style: kBody),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: AppTheme.secondaryButton(
                    label: 'Batal',
                    onTap: () => Navigator.pop(sheetContext, false),
                  ),
                ),
                const SizedBox(width: kGap),
                Expanded(
                  child: SizedBox(
                    height: 48,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: kError,
                        foregroundColor: Colors.white,
                      ),
                      child: Text(confirmLabel),
                      onPressed: () => Navigator.pop(sheetContext, true),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    initData();
    signatureText = widget.account.signatureImage;
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    refreshCanvas();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTheme.modernAppBar(
        title: widget.account.name ?? 'Ubah akun',
        showBack: true,
        context: context,
        actions: [
          IconButton(
            tooltip: 'Hapus akun',
            onPressed: _delete,
            icon: const Icon(LucideIcons.trash2, color: kError, size: 22),
          ),
          const SizedBox(width: 4),
        ],
      ),
      backgroundColor: kSurface,
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            _buildTabBar(),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _KeepAlive(child: _buildAkunTab()),
                  _KeepAlive(child: _buildPendidikanTab()),
                  _KeepAlive(child: _buildLainnyaTab()),
                  _KeepAlive(child: _buildSignatureTab()),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildSaveBar(),
    );
  }

  Widget _buildTabBar() {
    // Sits on the page surface; a hairline below closes the header.
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: kBorder)),
      ),
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        // First tab lines up with the page gutter of the form below.
        padding: const EdgeInsets.symmetric(horizontal: kGutter),
        labelPadding: const EdgeInsets.only(right: 24),
        indicatorSize: TabBarIndicatorSize.label,
        // Fluent tab: brand label with a 2px brand underline at the bottom.
        indicator: const UnderlineTabIndicator(
          borderSide: BorderSide(color: kPrimary, width: 2),
        ),
        labelColor: kPrimary,
        unselectedLabelColor: kTextMuted,
        dividerColor: Colors.transparent,
        dividerHeight: 0,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        labelStyle: const TextStyle(
            fontFamily: kFontFamily, fontWeight: FontWeight.w600, fontSize: 14),
        unselectedLabelStyle: const TextStyle(
            fontFamily: kFontFamily, fontWeight: FontWeight.w400, fontSize: 14),
        tabs: const [
          Tab(height: 48, text: 'Data diri'),
          Tab(height: 48, text: 'Pendidikan'),
          Tab(height: 48, text: 'Kontak & alamat'),
          Tab(height: 48, text: 'Tanda tangan'),
        ],
      ),
    );
  }

  Widget _buildTabPage(List<Widget> children) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(kGutter, 16, kGutter, 32),
      children: children,
    );
  }

  Widget _buildAkunTab() {
    return _buildTabPage([
      AppTheme.sectionHeader(
        title: 'Identitas',
        subtitle: 'Dipakai untuk mengisi identitas di surat',
        padding: const EdgeInsets.only(bottom: 12),
      ),
      _buildInput(_nameController, 'Nama lengkap', isRequired: true),
      _buildInput(_placeAndDateOfBirthController, 'Tempat, tanggal lahir',
          isRequired: true, hint: 'Contoh: Surabaya, 1 Januari 1998'),
      _buildInput(_genderController, 'Jenis kelamin',
          isRequired: true, hint: 'Laki-laki atau Perempuan'),
      _buildInput(_religionController, 'Agama'),
      _buildInput(_maritalStatusController, 'Status perkawinan'),
      _buildInput(_parentNameController, 'Nama orang tua/wali', isLast: true),
      const SizedBox(height: kSectionGap),
      AppTheme.sectionHeader(
        title: 'Pekerjaan',
        subtitle: 'Untuk surat kantor, lamaran, dan surat tugas',
        padding: const EdgeInsets.only(bottom: 12),
      ),
      _buildInput(_positionController, 'Jabatan',
          hint: 'Contoh: Staf Administrasi', isLast: true),
    ]);
  }

  Widget _buildPendidikanTab() {
    return _buildTabPage([
      AppTheme.sectionHeader(
        title: 'Sekolah atau kampus',
        subtitle: 'Untuk surat sekolah dan kampus. Boleh dikosongkan.',
        padding: const EdgeInsets.only(bottom: 12),
      ),
      _buildInput(_educationNumberController, 'NIS/NIM/nomor pelajar'),
      _buildInput(_lastEducationController, 'Pendidikan terakhir'),
      _buildInput(_educationClassController, 'Kelas/semester/tingkat'),
      _buildInput(_educationInstitutionController, 'Sekolah/kampus/institusi'),
      _buildInput(_educationFacultyController, 'Fakultas'),
      _buildInput(_educationStudyProgramController, 'Program studi'),
      _buildInput(_educationAddressController, 'Alamat sekolah/kampus',
          isLast: true),
    ]);
  }

  Widget _buildLainnyaTab() {
    return _buildTabPage([
      AppTheme.sectionHeader(
          title: 'Kontak', padding: const EdgeInsets.only(bottom: 12)),
      _buildInput(_telephoneController, 'Nomor telepon',
          isRequired: true,
          hint: 'Contoh: 0812 3456 7890',
          keyboardType: TextInputType.phone),
      _buildInput(_emailController, 'Email',
          keyboardType: TextInputType.emailAddress, isLast: true),
      const SizedBox(height: kSectionGap),
      AppTheme.sectionHeader(
        title: 'Alamat',
        subtitle: 'Kota dipakai di baris tempat dan tanggal surat',
        padding: const EdgeInsets.only(bottom: 12),
      ),
      _buildInput(_addressController, 'Alamat'),
      _buildInput(_letterCityWrittenController, 'Kota tempat menulis surat',
          isRequired: true, hint: 'Contoh: Surabaya', isLast: true),
      const SizedBox(height: kSectionGap),
      AppTheme.sectionHeader(
          title: 'Lainnya', padding: const EdgeInsets.only(bottom: 12)),
      _buildInput(_heightOrWeightController, 'Tinggi/berat badan',
          hint: 'Contoh: 165 cm/60 kg', isLast: true),
    ]);
  }

  Widget _buildSignatureTab() {
    return _buildTabPage([
      AppTheme.sectionHeader(
        title: 'Tanda tangan Anda',
        subtitle: 'Gambar tanda tangan di atas garis. Dipakai saat surat '
            'memakai tanda tangan.',
        padding: const EdgeInsets.only(bottom: 16),
      ),
      Container(
        width: double.infinity,
        height: 240,
        // White card to sign on, with the signing line.
        decoration: AppTheme.cardDecoration(),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(kRadiusLg),
          child: Stack(
            children: [
              const Positioned(
                left: 28,
                right: 28,
                bottom: 56,
                child: Divider(height: 1, thickness: 1, color: kBorder),
              ),
              if (signatureText != null)
                Positioned.fill(
                  child: Image.memory(
                    const Base64Decoder().convert(signatureText ?? ''),
                    fit: BoxFit.contain,
                  ),
                ),
              _signatureView,
            ],
          ),
        ),
      ),
      const SizedBox(height: 16),
      const Text('Ketebalan garis', style: kSectionTitle),
      const SizedBox(height: 8),
      SizedBox(
        width: double.infinity,
        child: SegmentedButton<double>(
          showSelectedIcon: false,
          segments: [
            for (final (label, width) in _penWidths)
              ButtonSegment(
                value: width,
                label: Text(label),
                icon: Container(
                  width: 18,
                  height: width.clamp(2, 6),
                  decoration: BoxDecoration(
                    color: kInk,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
          ],
          selected: {_penWidth},
          onSelectionChanged: (selection) => _changePenWidth(selection.first),
          style: SegmentedButton.styleFrom(
            backgroundColor: kCardWhite,
            selectedBackgroundColor: kPrimary.withValues(alpha: 0.12),
            selectedForegroundColor: kPrimary,
            foregroundColor: kInk,
            side: const BorderSide(color: kBorder),
          ),
        ),
      ),
      const SizedBox(height: 12),
      Center(
        child: TextButton.icon(
          style: TextButton.styleFrom(foregroundColor: kError),
          icon: const Icon(LucideIcons.eraser, size: 18),
          label: const Text('Hapus tanda tangan'),
          onPressed: () {
            _signatureView.clear();
            setState(() {
              signatureText = null;
            });
          },
        ),
      ),
    ]);
  }

  Widget _buildSaveBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(kGutter, 12, kGutter, 12),
      decoration: const BoxDecoration(
        color: kCardWhite,
        border: Border(top: BorderSide(color: kBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Sticky above the save button on every tab.
            const BannerAdWidget(
              margin: EdgeInsets.only(bottom: 12),
              placement: BannerPlacement.editAccountPage,
            ),
            AppTheme.primaryButton(
              label: 'Simpan perubahan',
              onTap: () => submit(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInput(
    TextEditingController controller,
    String label, {
    bool isRequired = false,
    String? hint,
    TextInputType? keyboardType,
    bool isLast = false,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: isLast ? 0 : kGap),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        textCapitalization: keyboardType == null
            ? TextCapitalization.sentences
            : TextCapitalization.none,
        validator: isRequired
            ? (value) {
                if (value == null || value.isEmpty) {
                  return '$label wajib diisi';
                }
                return null;
              }
            : null,
        decoration: AppTheme.inputDecoration(
          label: label,
          hint: hint,
          isRequired: isRequired,
        ),
      ),
    );
  }
}

class _KeepAlive extends StatefulWidget {
  final Widget child;
  const _KeepAlive({required this.child});

  @override
  State<_KeepAlive> createState() => _KeepAliveState();
}

class _KeepAliveState extends State<_KeepAlive>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
