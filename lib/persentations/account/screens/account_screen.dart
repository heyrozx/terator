// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/loading_overlay.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/models/account_model.dart';
import 'package:terator/persentations/account/account_cubits/cubit/account_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:terator/persentations/account/screens/account_create_screen.dart';
import 'package:terator/persentations/account/screens/account_update_screen.dart';
import 'package:terator/persentations/ads/widgets/banner_ad_widget.dart';
import 'package:terator/persentations/subscription/cubit/subscription_cubit.dart';
import 'package:terator/repositories/account_repository.dart';
import 'package:terator/utils/custom_snackbar.dart';
import 'package:terator/utils/search_field.dart';

import '../../subscription/widgets/premium_gate.dart';

enum StatusAd { initial, loaded }

class AccountScreen extends StatefulWidget {
  const AccountScreen({super.key});

  @override
  State<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends State<AccountScreen> {
  final ScrollController _scrollController = ScrollController();
  final AccountRepository _accountRepo = AccountRepository();
  String _query = '';

  void onScroll() {
    double maxScroll = _scrollController.position.maxScrollExtent;
    double currentScroll = _scrollController.position.pixels;

    if (currentScroll == maxScroll &&
        !context.read<AccountCubit>().hasReachMax) {
      context.read<AccountCubit>().getAccounts(isInit: false);
    }
  }

  Future<void> _refresh() async {
    context.read<AccountCubit>().getAccounts(isInit: true);
  }

  Future<void> delete(AccountModel account) async {
    LoadingOverlay.show(context);
    await _accountRepo.delete(account.id!);
    _refresh();
    LoadingOverlay.hide();
    CustomSnackbar.show(context,
        type: SnackbarType.success, message: "Akun dihapus");
  }

  @override
  void initState() {
    // Fresh screen = no search (the cubit is global and may hold an old one).
    context.read<AccountCubit>().applyFilter();

    _scrollController.addListener(onScroll);
    super.initState();
  }

  Future<void> _openCreate(
      {required bool isPremium, required int accountCount}) async {
    if (!isPremium && accountCount > 3) {
      // Open the form right away once the user has just bought Premium.
      if (!await PremiumGate.show(context) || !mounted) return;
    }

    Navigator.push(context, MaterialPageRoute(builder: (builder) {
      return const AccountCreateScreen();
    })).then((value) {
      if (value == true) {
        _refresh();
      }
    });
  }

  void _openUpdate(AccountModel account) {
    Navigator.push(context, MaterialPageRoute(builder: (builder) {
      return AccountUpdateScreen(account: account);
    })).then((value) {
      if (value == true) {
        _refresh();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AccountCubit, AccountState>(
      builder: (context, stateAccount) {
        int accountCount = 0;
        if (stateAccount.status == AccountStatusCubit.success) {
          // Unfiltered total, so searching can't bypass the free limit.
          accountCount = stateAccount.total;
        }
        return BlocBuilder<SubscriptionCubit, SubscriptionState>(
          builder: (context, subscription) {
            void openCreate() => _openCreate(
                isPremium: subscription.isPremium, accountCount: accountCount);
            return Scaffold(
              backgroundColor: kSurface,
              body: RefreshIndicator(
                backgroundColor: kCardWhite,
                color: kPrimary,
                displacement: 20,
                onRefresh: () => _refresh(),
                child: CustomScrollView(
                  controller: _scrollController,
                  physics: const AlwaysScrollableScrollPhysics(
                      parent: BouncingScrollPhysics()),
                  slivers: [
                    const SliverToBoxAdapter(
                      child: PageTitle(
                        title: 'Akun Surat',
                        caption:
                            'Data diri yang otomatis mengisi setiap surat.',
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: SearchField(
                        padding:
                            const EdgeInsets.symmetric(horizontal: kGutter),
                        hint: 'Cari nama, alamat, telepon, atau email',
                        onSearch: (q) {
                          setState(() => _query = q);
                          context.read<AccountCubit>().applyFilter(query: q);
                        },
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: BannerAdWidget(
                        placement: BannerPlacement.accountPage,
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: _buildList(stateAccount, openCreate),
                    ),
                    // Room for the FAB so it never covers the last row.
                    SliverToBoxAdapter(
                        child: SizedBox(
                            height: 88 + MediaQuery.paddingOf(context).bottom)),
                  ],
                ),
              ),
              // Lifted above the floating bottom bar the page extends behind.
              floatingActionButton: Padding(
                padding: EdgeInsets.only(
                    bottom: MediaQuery.paddingOf(context).bottom),
                child: Badge(
                  isLabelVisible: !subscription.isPremium && accountCount > 3,
                  alignment: Alignment.topLeft,
                  backgroundColor: kPremium,
                  label: const Icon(LucideIcons.crown, size: 12, color: kInk),
                  // Shape and ink fill come from the app's FAB theme.
                  child: FloatingActionButton.extended(
                    onPressed: openCreate,
                    icon: const Icon(LucideIcons.userPlus, size: 20),
                    label: const Text(
                      'Tambah akun',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildList(AccountState state, VoidCallback openCreate) {
    if (state.status == AccountStatusCubit.failure) {
      return EmptyState(
        icon: LucideIcons.circleAlert,
        iconColor: kError,
        title: 'Akun surat gagal dimuat',
        message:
            'Daftar akun tidak bisa dibaca dari penyimpanan. Coba muat ulang.',
        actionLabel: 'Muat ulang',
        onAction: _refresh,
      );
    }
    if (state.status != AccountStatusCubit.success) {
      return CardGroup(
        margin: _listMargin,
        children: List.generate(
            5,
            (i) => Column(children: [
                  const _AccountRowSkeleton(),
                  if (i < 4) const RowDivider(indent: _dividerIndent),
                ])),
      );
    }
    final accounts = state.accounts ?? [];
    if (accounts.isEmpty) {
      if (_query.trim().isNotEmpty) {
        return const EmptyState(
          icon: LucideIcons.searchX,
          title: 'Akun tidak ditemukan',
          message: 'Coba kata kunci lain.',
        );
      }
      return EmptyState(
        icon: LucideIcons.userPlus,
        title: 'Belum ada akun surat',
        message:
            'Akun surat menyimpan data diri Anda, lalu otomatis mengisi setiap surat yang dibuat.',
        actionLabel: 'Buat akun surat',
        onAction: openCreate,
      );
    }
    // One continuous Fluent card holds every account row.
    return CardGroup(
      margin: _listMargin,
      children: [
        ListView.separated(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: EdgeInsets.zero,
          itemCount: state.hasReachMax ? accounts.length : accounts.length + 1,
          separatorBuilder: (_, __) => const RowDivider(indent: _dividerIndent),
          itemBuilder: (context, index) {
            if (index >= accounts.length) return const _AccountRowSkeleton();
            final account = accounts[index];
            return _AccountRow(
              account: account,
              onTap: () => _openUpdate(account),
              onMore: () => _showOptions(account),
            );
          },
        ),
      ],
    );
  }

  Future<void> _showOptions(AccountModel account) {
    return AppTheme.showModernBottomSheet(
      context: context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: kGap),
            child: Text(
              account.name ?? '',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: kSectionTitle,
            ),
          ),
          PlainRow(
            padding: const EdgeInsets.symmetric(vertical: 13),
            leading: const Icon(LucideIcons.userPen, size: 20, color: kPrimary),
            title: 'Ubah akun',
            onTap: () {
              Navigator.pop(context);
              _openUpdate(account);
            },
          ),
          const Divider(height: 1, thickness: 1, indent: 36, color: kBorder),
          PlainRow(
            padding: const EdgeInsets.symmetric(vertical: 13),
            leading: const Icon(LucideIcons.trash2, size: 20, color: kError),
            title: 'Hapus akun',
            titleColor: kError,
            onTap: () {
              Navigator.pop(context);
              _showDeleteModal(account);
            },
          ),
        ],
      ),
    );
  }

  Future<void> _showDeleteModal(AccountModel account) {
    return AppTheme.showModernBottomSheet(
      context: context,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text('Hapus akun ini?', style: kSectionTitle),
          const SizedBox(height: 8),
          Text(
            'Akun "${account.name}" akan dihapus. Surat yang sudah tersimpan tidak ikut terhapus.',
            style: kBody,
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: AppTheme.secondaryButton(
                  label: 'Batal',
                  onTap: () => Navigator.pop(context),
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
                    child: const Text('Hapus akun'),
                    onPressed: () {
                      Navigator.pop(context);
                      delete(account);
                    },
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// Text start of a row: gutter + 40px avatar + 16px gap.
const double _dividerIndent = kGutter + 40 + 16;

const EdgeInsets _listMargin =
    EdgeInsets.fromLTRB(kGutter, kGap + 8, kGutter, 0);

class _AccountRow extends StatelessWidget {
  final AccountModel account;
  final VoidCallback onTap;
  final VoidCallback onMore;

  const _AccountRow({
    required this.account,
    required this.onTap,
    required this.onMore,
  });

  /// What tells two accounts apart: role or school, and the city letters are
  /// written in. Falls back to the phone number.
  String get _caption {
    String clean(String? v) => v?.trim() ?? '';
    final role = clean(account.position).isNotEmpty
        ? clean(account.position)
        : clean(account.educationInstitution);
    final parts = [role, clean(account.letterCityWritten)]
        .where((p) => p.isNotEmpty)
        .toList();
    if (parts.isEmpty) return clean(account.telephone);
    return parts.join(' · ');
  }

  @override
  Widget build(BuildContext context) {
    final caption = _caption;
    return PlainRow(
      padding: const EdgeInsets.fromLTRB(kGutter, 10, 8, 10),
      leading: AppTheme.avatarInitial(account.name ?? ''),
      title: account.name ?? '',
      subtitle: caption.isEmpty ? null : caption,
      onTap: onTap,
      trailing: IconButton(
        tooltip: 'Opsi akun',
        onPressed: onMore,
        icon: const Icon(LucideIcons.ellipsis, color: kTextSecondary, size: 20),
      ),
    );
  }
}

class _AccountRowSkeleton extends StatelessWidget {
  const _AccountRowSkeleton();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: kGutter, vertical: 13),
      child: Row(
        children: [
          SkeletonBox(width: 40, height: 40, radius: 20),
          SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SkeletonBox(height: 12, width: 150),
                SizedBox(height: 8),
                SkeletonBox(height: 10, width: 100),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
