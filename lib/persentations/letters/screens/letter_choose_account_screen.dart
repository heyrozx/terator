import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/persentations/letters/screens/letter_editor_screen.dart';
import 'package:terator/persentations/navbar.dart';
import 'package:terator/repositories/account_repository.dart';

class LetterChooseAccountScreen extends StatefulWidget {
  final String keyLetter, title;

  /// Values from the "Isi Data Surat" form (empty when skipped).
  final Map<String, String> vars;
  const LetterChooseAccountScreen(
      {super.key,
      required this.keyLetter,
      required this.title,
      this.vars = const {}});

  @override
  State<LetterChooseAccountScreen> createState() =>
      _LetterChooseAccountScreenState();
}

class _LetterChooseAccountScreenState extends State<LetterChooseAccountScreen> {
  final AccountRepository _accountRepo = AccountRepository();
  late Future<List<AccountModel>> _accountsFuture;
  AccountModel? _selected;
  bool _withSignature = true;

  @override
  void initState() {
    super.initState();
    _loadAccounts();
  }

  // Kept in a field: FutureBuilder would refetch on every selection change
  // if the query ran inside build.
  void _loadAccounts() {
    _accountsFuture = _accountRepo.all().then((accounts) {
      // With a single account there is nothing to choose.
      if (accounts.length == 1) _select(accounts.first, rebuild: false);
      return accounts;
    });
  }

  void _select(AccountModel account, {bool rebuild = true}) {
    void apply() {
      _selected = account;
      _withSignature = account.signatureImage != null;
    }

    rebuild ? setState(apply) : apply();
  }

  void _openEditor() {
    final account = _selected;
    if (account == null) return;
    Navigator.push(context, MaterialPageRoute(builder: (builder) {
      return LetterEditorScreen(
        title: widget.title,
        keyLetter: widget.keyLetter,
        vars: widget.vars,
        account: account,
        withSignature: account.signatureImage != null && _withSignature,
      );
    }));
  }

  void _createAccount() {
    Navigator.pushAndRemoveUntil<void>(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const Navbar(selectedIndex: 2),
      ),
      ModalRoute.withName('/account-screen'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppTheme.modernAppBar(
        title: 'Pilih akun surat',
        showBack: true,
        context: context,
      ),
      backgroundColor: kSurface,
      body: FutureBuilder<List<AccountModel>>(
        future: _accountsFuture,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: SingleChildScrollView(
                child: EmptyState(
                  icon: LucideIcons.circleAlert,
                  iconColor: kError,
                  title: 'Akun surat gagal dimuat',
                  message: 'Data akun tidak terbaca. Coba muat ulang.',
                  actionLabel: 'Muat ulang',
                  onAction: () => setState(_loadAccounts),
                ),
              ),
            );
          }
          if (!snapshot.hasData) return const _AccountListSkeleton();

          final accounts = snapshot.data!;
          if (accounts.isEmpty) {
            return Center(
              child: SingleChildScrollView(
                child: EmptyState(
                  icon: LucideIcons.userPlus,
                  title: 'Belum ada akun surat',
                  message: 'Akun surat menyimpan data diri yang dipakai '
                      'untuk mengisi surat ini.',
                  actionLabel: 'Buat akun surat',
                  onAction: _createAccount,
                ),
              ),
            );
          }

          final selected = _selected;
          return Column(
            children: [
              Expanded(
                child: ListView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(kGutter, 4, kGutter, 24),
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(bottom: kGap),
                      child: Text(
                        'Data akun yang dipilih akan mengisi surat ini.',
                        style: kBody,
                      ),
                    ),
                    for (final account in accounts)
                      _AccountRow(
                        account: account,
                        selected: selected?.id == account.id,
                        onTap: () => _select(account),
                      ),
                    if (selected != null &&
                        selected.signatureImage != null) ...[
                      const SizedBox(height: kGap),
                      _buildSignatureSwitch(selected),
                    ],
                  ],
                ),
              ),
              ColoredBox(
                color: kCardWhite,
                child: SafeArea(
                  top: false,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: kGutter, vertical: 12),
                    child: AppTheme.primaryButton(
                      label: 'Buka editor surat',
                      icon: LucideIcons.filePen,
                      onTap: selected == null ? null : _openEditor,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSignatureSwitch(AccountModel account) {
    return Material(
      color: kCardWhite,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => setState(() => _withSignature = !_withSignature),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
          child: Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: kPrimarySoft,
                  borderRadius: BorderRadius.circular(kRadiusSm + 2),
                ),
                child: const Icon(LucideIcons.signature,
                    color: kPrimary, size: 18),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Pakai tanda tangan',
                        style: kLabel.copyWith(fontSize: 14)),
                    const SizedBox(height: 2),
                    Text(
                      'Tanda tangan ${account.name ?? ''} ditempel di surat',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: kCaption,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Switch(
                value: _withSignature,
                onChanged: (v) => setState(() => _withSignature = v),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AccountRow extends StatelessWidget {
  final AccountModel account;
  final bool selected;
  final VoidCallback onTap;

  const _AccountRow({
    required this.account,
    required this.selected,
    required this.onTap,
  });

  String get _detail {
    final parts = [account.position, account.telephone]
        .where((v) => v != null && v.trim().isNotEmpty)
        .cast<String>()
        .toList();
    if (parts.isNotEmpty) return parts.join(' · ');
    return account.address ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final detail = _detail;
    return Padding(
      padding: const EdgeInsets.only(bottom: kGap),
      child: Material(
        color: Colors.transparent,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        clipBehavior: Clip.antiAlias,
        child: Ink(
          decoration: selected
              ? AppTheme.selectedDecoration(radius: 14)
              : AppTheme.cardDecoration(radius: 14),
          child: InkWell(
            onTap: onTap,
            child: Semantics(
              selected: selected,
              inMutuallyExclusiveGroup: true,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 8, 12),
                child: Row(
                  children: [
                    _Avatar(name: account.name ?? '', onTint: selected),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            account.name ?? '',
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: kLabel.copyWith(fontSize: 15),
                          ),
                          if (detail.isNotEmpty) ...[
                            const SizedBox(height: 2),
                            Text(
                              detail,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: kCaption,
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      selected ? LucideIcons.circleCheck : LucideIcons.circle,
                      color: selected ? kPrimary : kTextMuted,
                      size: 22,
                    ),
                    const SizedBox(width: 6),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Initial avatar that flips to white on the selected tint, where the
/// standard kPrimarySoft circle would disappear into the row.
class _Avatar extends StatelessWidget {
  final String name;
  final bool onTint;
  const _Avatar({required this.name, required this.onTint});

  @override
  Widget build(BuildContext context) {
    final initial = name.trim().isNotEmpty ? name.trim()[0].toUpperCase() : '?';
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: onTint ? kCardWhite : kPrimarySoft,
        shape: BoxShape.circle,
      ),
      child: Text(
        initial,
        style: const TextStyle(
          color: kPrimaryDark,
          fontWeight: FontWeight.w700,
          fontSize: 16,
        ),
      ),
    );
  }
}

class _AccountListSkeleton extends StatelessWidget {
  const _AccountListSkeleton();

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(kGutter, 4, kGutter, 24),
      children: [
        const SkeletonBox(width: 240, height: 14),
        const SizedBox(height: 12),
        for (var i = 0; i < 4; i++)
          Container(
            margin: const EdgeInsets.only(bottom: kGap),
            padding: const EdgeInsets.all(12),
            decoration: AppTheme.cardDecoration(radius: 14),
            child: const Row(
              children: [
                SkeletonBox(width: 40, height: 40, radius: 20),
                SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SkeletonBox(width: 140, height: 12),
                      SizedBox(height: 8),
                      SkeletonBox(width: 200, height: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
