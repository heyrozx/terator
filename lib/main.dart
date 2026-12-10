import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:terator/core/styles.dart';
import 'package:terator/persentations/account/account_cubits/cubit/account_cubit.dart';
import 'package:terator/persentations/bookmarks/cubit/bookmark_cubit.dart';
import 'package:terator/persentations/my_files/cubits/file_cubit/file_cubit.dart';
import 'package:terator/persentations/subscription/cubit/subscription_cubit.dart';
import 'package:terator/persentations/navbar.dart';
import 'package:terator/persentations/onboarding/screens/onboarding_screen.dart';
import 'package:upgrader/upgrader.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  if (!kIsWeb) MobileAds.instance.initialize();
  await initializeDateFormatting('id_ID', null);
  final bool onboardingDone = await OnboardingScreen.isDone();
  runApp(MyApp(showOnboarding: !onboardingDone));
}

class MyApp extends StatelessWidget {
  final bool showOnboarding;
  const MyApp({super.key, this.showOnboarding = false});
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => AccountCubit(),
        ),
        BlocProvider(
          create: (context) => FileCubit(),
        ),
        BlocProvider(
          create: (context) => SubscriptionCubit()..init(),
        ),
        BlocProvider(
          create: (context) => BookmarkCubit()..load(),
        ),
      ],
      child: MaterialApp(
        title: 'Terator',
        theme: _buildTheme(),
        debugShowCheckedModeBanner: false,
        // App hanya mendukung Bahasa Indonesia: kunci locale agar teks bawaan
        // Material (dialog, tooltip, dll.) tidak tampil dalam bahasa perangkat.
        locale: const Locale('id', 'ID'),
        supportedLocales: const [Locale('id', 'ID')],
        localizationsDelegates: const [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: UpgradeAlert(
            upgrader: Upgrader(messages: UpgraderMessages(code: 'id')),
            showIgnore: false,
            showLater: false,
            showReleaseNotes: false,
            child: showOnboarding ? const OnboardingScreen() : const Navbar()),
      ),
    );
  }
}

ThemeData _buildTheme() {
  final base = ThemeData(useMaterial3: true, fontFamily: kFontFamily);
  final textTheme = base.textTheme.apply(
    fontFamily: kFontFamily,
    bodyColor: kInk,
    displayColor: kInk,
  );
  return base.copyWith(
    colorScheme: const ColorScheme.light(
      primary: kPrimary,
      onPrimary: Colors.white,
      primaryContainer: kPrimarySoft,
      onPrimaryContainer: kPrimaryDark,
      secondary: kPrimaryDark,
      onSecondary: Colors.white,
      surface: kSurface,
      onSurface: kInk,
      onSurfaceVariant: kTextSecondary,
      surfaceContainerHighest: kSurfaceVariant,
      outline: kBorder,
      outlineVariant: kBorder,
      error: kError,
      onError: Colors.white,
    ),
    scaffoldBackgroundColor: kSurface,
    textTheme: textTheme,
    appBarTheme: AppBarTheme(
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      backgroundColor: kSurface,
      surfaceTintColor: Colors.transparent,
      foregroundColor: kInk,
      titleTextStyle: TextStyle(
        fontFamily: kFontFamily,
        color: kInk,
        fontWeight: FontWeight.w600,
        fontSize: 18,
      ),
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: kCardWhite,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kRadiusLg),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: kCardWhite,
      // Underline borders keep a floating label inside the filled box.
      border: const UnderlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(kRadiusMd)),
        borderSide: BorderSide.none,
      ),
      enabledBorder: const UnderlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(kRadiusMd)),
        borderSide: BorderSide.none,
      ),
      focusedBorder: const UnderlineInputBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(kRadiusMd)),
        borderSide: BorderSide(color: kPrimary, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        minimumSize: const Size(48, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kRadiusMd),
        ),
        textStyle: TextStyle(
            fontFamily: kFontFamily, fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: kPrimary,
        foregroundColor: Colors.white,
        elevation: 0,
        minimumSize: const Size(48, 48),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kRadiusMd),
        ),
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 24),
        textStyle: TextStyle(
            fontFamily: kFontFamily, fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: kPrimaryDark,
        backgroundColor: kPrimarySoft,
        minimumSize: const Size(48, 48),
        side: BorderSide.none,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(kRadiusMd),
        ),
        textStyle: TextStyle(
            fontFamily: kFontFamily, fontWeight: FontWeight.w600, fontSize: 15),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: kPrimary,
        minimumSize: const Size(48, 48),
        textStyle: TextStyle(
            fontFamily: kFontFamily, fontWeight: FontWeight.w600, fontSize: 14),
      ),
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: kPrimary,
      foregroundColor: Colors.white,
      elevation: 2,
      highlightElevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kRadiusLg),
      ),
    ),
    // Fluent bottom navigation: white bar, brand icon and label on the
    // selected tab, no pill indicator.
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: kCardWhite,
      surfaceTintColor: Colors.transparent,
      indicatorColor: Colors.transparent,
      elevation: 0,
      height: 62,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => TextStyle(
          fontFamily: kFontFamily,
          fontSize: 12,
          fontWeight: states.contains(WidgetState.selected)
              ? FontWeight.w700
              : FontWeight.w500,
          color: states.contains(WidgetState.selected) ? kPrimary : kTextMuted,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          size: 22,
          color: states.contains(WidgetState.selected) ? kPrimary : kTextMuted,
        ),
      ),
    ),
    chipTheme: ChipThemeData(
      backgroundColor: kSurfaceVariant,
      selectedColor: kPrimary,
      side: BorderSide.none,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kRadiusFull),
      ),
      labelStyle: TextStyle(
          fontFamily: kFontFamily,
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: kInk),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected) ? Colors.white : kTextMuted),
      trackColor: WidgetStateProperty.resolveWith((states) =>
          states.contains(WidgetState.selected) ? kPrimary : kBorder),
      trackOutlineColor: WidgetStateProperty.all(Colors.transparent),
    ),
    dialogTheme: DialogThemeData(
      backgroundColor: kCardWhite,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kRadiusLg),
      ),
      titleTextStyle: TextStyle(
          fontFamily: kFontFamily,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: kInk),
      contentTextStyle: TextStyle(
          fontFamily: kFontFamily,
          fontSize: 14,
          color: kTextSecondary,
          height: 1.45),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: kCardWhite,
      surfaceTintColor: Colors.transparent,
    ),
    listTileTheme: const ListTileThemeData(
      iconColor: kTextSecondary,
      minVerticalPadding: 12,
    ),
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color: kPrimary,
      linearTrackColor: kSurfaceVariant,
    ),
    dividerTheme: const DividerThemeData(
      color: kBorder,
      thickness: 1,
      space: 0,
    ),
    textSelectionTheme: TextSelectionThemeData(
      cursorColor: kPrimary,
      selectionColor: kPrimary.withValues(alpha: 0.2),
      selectionHandleColor: kPrimary,
    ),
  );
}
