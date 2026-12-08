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

  void _openCreate({required bool isPremium, required int accountCount}) {
    if (!isPremium && accountCount > 3) {
      PremiumGate.show(context);
      return;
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
                    SliverToBoxAdapter(
                      child: SearchField(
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
                    // Room for the FAB, which sits above the navigation bar.
                    const SliverToBoxAdapter(child: SizedBox(height: 160)),
                  ],
                ),
              ),
              floatingActionButton: Padding(
                padding: const EdgeInsets.only(bottom: 84),
                child: Badge(
                  isLabelVisible: !subscription.isPremium && accountCount > 3,
                  alignment: Alignment.topLeft,
                  backgroundColor: kPremium,
                  label: const Icon(LucideIcons.crown, size: 12, color: kInk),
                  child: FloatingActionButton.extended(
                    onPressed: openCreate,
                    elevation: 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(kRadiusMd),
                    ),
                    icon: const Icon(LucideIcons.userPlus, size: 20),
                    label: const Text(
                      'Tambah akun',
                      style: TextStyle(fontWeight: FontWeight.w700),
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
      return Padding(
        padding: const EdgeInsets.only(top: 12),
        child: Column(
          children: List.generate(5, (_) => const _AccountRowSkeleton()),
        ),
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
            'Akun surat menyimpan data diri Anda, lalu otomatis mengisi surat yang Anda buat.',
        actionLabel: 'Buat akun surat',
        onAction: openCreate,
      );
    }
    return ListView.builder(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      padding: const EdgeInsets.only(top: 12),
      itemCount: state.hasReachMax ? accounts.length : accounts.length + 1,
      itemBuilder: (context, index) {
        if (index >= accounts.length) return const _AccountRowSkeleton();
        final account = accounts[index];
        return _AccountRow(
          account: account,
          onTap: () => _openUpdate(account),
          onDelete: () => _showDeleteModal(account),
        );
      },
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
          const SizedBox(height: 24),
          Row(
            children: [
              Expanded(
                child: AppTheme.secondaryButton(
                  label: 'Batal',
                  onTap: () => Navigator.pop(context),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: SizedBox(
                  height: 52,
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

class _AccountRow extends StatelessWidget {
  final AccountModel account;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const _AccountRow({
    required this.account,
    required this.onTap,
    required this.onDelete,
  });

  String get _caption {
    final position = account.position?.trim() ?? '';
    if (position.isNotEmpty) return position;
    final address = account.address?.trim() ?? '';
    if (address.isNotEmpty) return address;
    return account.telephone ?? '';
  }

  @override
  Widget build(BuildContext context) {
    final caption = _caption;
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      decoration: AppTheme.cardDecoration(radius: kRadiusMd),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(kRadiusMd),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 4, 12),
            child: Row(
              children: [
                AppTheme.avatarInitial(account.name ?? '', size: 40),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        account.name ?? '',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: kLabel.copyWith(fontSize: 14),
                      ),
                      if (caption.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          caption,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: kCaption,
                        ),
                      ],
                    ],
                  ),
                ),
                IconButton(
                  tooltip: 'Hapus akun',
                  onPressed: onDelete,
                  icon: const Icon(LucideIcons.trash2,
                      color: kTextMuted, size: 20),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AccountRowSkeleton extends StatelessWidget {
  const _AccountRowSkeleton();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      padding: const EdgeInsets.all(14),
      decoration: AppTheme.cardDecoration(radius: kRadiusMd),
      child: const Row(
        children: [
          SkeletonBox(width: 40, height: 40, radius: 20),
          SizedBox(width: 14),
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
