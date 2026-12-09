import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/persentations/account/screens/account_screen.dart';
import 'package:terator/persentations/home/screens/home_screen.dart';
import 'package:terator/persentations/my_files/screens/my_file_screen.dart';
import 'package:terator/persentations/settings/screens/setting_screen.dart';
import 'package:terator/persentations/subscription/cubit/subscription_cubit.dart';
import 'package:terator/persentations/subscription/widgets/premium_gate.dart';
import 'package:terator/utils/custom_snackbar.dart';

class Navbar extends StatefulWidget {
  final int? selectedIndex;
  const Navbar({super.key, this.selectedIndex});

  /// Switches the bottom-nav tab from a screen inside it
  /// (0 Beranda, 1 File Saya, 2 Akun Surat, 3 Pengaturan).
  static void switchTab(BuildContext context, int index) {
    context.findAncestorStateOfType<_NavbarState>()?._onItemTapped(index);
  }

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> {
  DateTime preBackpress = DateTime.now();
  int _selectedIndex = 0;
  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    MyFileScreen(),
    AccountScreen(),
    SettingScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  void initState() {
    if (widget.selectedIndex != null) {
      _selectedIndex = widget.selectedIndex!;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Tab roots carry their own large serif PageTitle; the bar only holds
      // the logo and the Premium entry point.
      appBar: AppBar(
        titleSpacing: kGutter,
        toolbarHeight: 52,
        title: Semantics(
          label: 'Terator',
          header: true,
          excludeSemantics: true,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                'assets/img/terator_mark.png',
                height: 24,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 8),
              const Text(
                'Terator',
                style: TextStyle(
                  color: kInk,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        actions: [_buildSubscriptionAction()],
      ),
      // Pages scroll behind the floating bar; their scroll views add
      // MediaQuery.paddingOf(context).bottom so the last row stays reachable.
      extendBody: true,
      body: _widgetOptions.elementAt(_selectedIndex),
      bottomNavigationBar: _FloatingNavBar(
        selectedIndex: _selectedIndex,
        onSelected: _onItemTapped,
      ),
    );
  }

  Widget _buildSubscriptionAction() {
    return BlocBuilder<SubscriptionCubit, SubscriptionState>(
      builder: (context, state) {
        final isPremium = state.isPremium;
        void onTap() {
          if (isPremium) {
            CustomSnackbar.show(context,
                message:
                    'Akun Premium aktif. Semua template dan kop surat bisa dipakai.',
                type: SnackbarType.success);
          } else {
            PremiumGate.show(context);
          }
        }

        final Widget visual = isPremium
            ? const PremiumBadge()
            : Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 10),
                decoration: BoxDecoration(
                  color: kPremiumSoft,
                  borderRadius: BorderRadius.circular(kRadiusSm),
                ),
                child: const Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(LucideIcons.crown, size: 16, color: kPremiumText),
                    SizedBox(width: 6),
                    Text(
                      'Premium',
                      style: TextStyle(
                        color: kPremiumText,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              );

        // The chip is drawn small, but the tappable area keeps the 48dp
        // minimum height of the app bar action slot.
        return Semantics(
          button: true,
          label: isPremium ? 'Status Premium' : 'Lihat paket Premium',
          excludeSemantics: true,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(kRadiusSm),
            child: Container(
              constraints: const BoxConstraints(minHeight: 48, minWidth: 48),
              padding: const EdgeInsets.symmetric(horizontal: 12),
              alignment: Alignment.center,
              child: visual,
            ),
          ),
        );
      },
    );
  }
}

class _NavItem {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  const _NavItem(this.icon, this.selectedIcon, this.label);
}

/// Icon-only bottom bar drawn as a white pill floating above the canvas.
/// Labels stay available as tooltips and screen-reader text.
class _FloatingNavBar extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  const _FloatingNavBar(
      {required this.selectedIndex, required this.onSelected});

  static const _items = [
    _NavItem(LucideIcons.house, LucideIcons.house, 'Beranda'),
    _NavItem(LucideIcons.folder, LucideIcons.folderOpen, 'File Saya'),
    _NavItem(LucideIcons.idCard, LucideIcons.idCard, 'Akun Surat'),
    _NavItem(LucideIcons.settings, LucideIcons.settings, 'Pengaturan'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      minimum: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(kGutter + 8, 4, kGutter + 8, 0),
        child: Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: kCardWhite,
            borderRadius: BorderRadius.circular(30),
            boxShadow: kShadowFloating,
          ),
          child: Row(
            children: [
              for (var i = 0; i < _items.length; i++)
                Expanded(child: _buildItem(i)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildItem(int index) {
    final item = _items[index];
    final selected = index == selectedIndex;
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
      child: Tooltip(
        message: item.label,
        child: InkResponse(
          onTap: () => onSelected(index),
          radius: 28,
          child: Center(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              width: 48,
              height: 40,
              decoration: BoxDecoration(
                color: selected ? kPrimarySoft : Colors.transparent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Icon(
                selected ? item.selectedIcon : item.icon,
                size: 22,
                color: selected ? kPrimary : kTextMuted,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
