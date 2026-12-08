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

  static const List<String> _titles = [
    'Beranda',
    'File Saya',
    'Akun Surat',
    'Pengaturan',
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
      appBar: _selectedIndex == 0
          ? AppBar(
              titleSpacing: kGutter,
              title: Semantics(
                label: 'Terator',
                header: true,
                excludeSemantics: true,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      'assets/img/terator_mark.png',
                      height: 28,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Terator',
                      style: TextStyle(
                        color: kInk,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                  ],
                ),
              ),
              actions: [_buildSubscriptionAction()],
            )
          : AppTheme.modernAppBar(
              title: _titles[_selectedIndex],
              actions: [_buildSubscriptionAction()],
            ),
      body: _widgetOptions.elementAt(_selectedIndex),
      // White bar on the tinted canvas: the contrast separates it, no line.
      bottomNavigationBar: NavigationBar(
        backgroundColor: kCardWhite,
        indicatorColor: kPrimarySoft,
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onItemTapped,
        destinations: const [
          NavigationDestination(
            icon: Icon(LucideIcons.house),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(LucideIcons.folder),
            selectedIcon: Icon(LucideIcons.folderOpen),
            label: 'File Saya',
          ),
          NavigationDestination(
            icon: Icon(LucideIcons.idCard),
            label: 'Akun Surat',
          ),
          NavigationDestination(
            icon: Icon(LucideIcons.settings),
            label: 'Pengaturan',
          ),
        ],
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
