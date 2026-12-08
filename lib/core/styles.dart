import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';

// Design tokens. Rationale and usage rules: docs/DESIGN.md.

// Brand: the blue of the Terator logo's T stroke; kViolet is its other end,
// used only for small accents next to the logo.
const Color kPrimary = Color(0xFF3B3FE6);
const Color kPrimaryDark = Color(0xFF2A2DB8);
const Color kPrimarySoft = Color(0xFFE7E8FD);
const Color kViolet = Color(0xFF8B3DF5);

// Neutrals, tinted toward the brand hue.
const Color kInk = Color(0xFF161A2B);
const Color kTextPrimary = kInk;
const Color kTextSecondary = Color(0xFF4D5368);
const Color kTextMuted = Color(0xFF6B7085);
// No grey outlines: cards are white on a brand-tinted canvas. kBorder is only
// for hairline dividers inside a card.
const Color kBorder = Color(0xFFE9EAF3);
const Color kSurface = Color(0xFFEEF0F8);
const Color kSurfaceVariant = Color(0xFFE4E6F2);
const Color kCardWhite = Color(0xFFFFFFFF);

// Premium accent. Text on kPremium is kInk; on kPremiumSoft it is kPremiumText.
const Color kPremium = Color(0xFFF2B200);
const Color kPremiumSoft = Color(0xFFFFF5D6);
const Color kPremiumText = Color(0xFF7A5200);

// Status.
const Color kSuccess = Color(0xFF12805C);
const Color kSuccessSoft = Color(0xFFE3F4EC);
const Color kError = Color(0xFFC8322B);
const Color kErrorSoft = Color(0xFFFCE9E8);
const Color kWarning = Color(0xFF9A5B00);

// Radii vary by role: paper sheets are almost square, cards are softer.
const double kRadiusPaper = 6.0;
const double kRadiusSm = 8.0;
const double kRadiusMd = 12.0;
const double kRadiusLg = 16.0;
const double kRadiusXl = 20.0;
const double kRadiusFull = 50.0;

// 4pt grid. Page gutter 16, gap inside a group 8, between groups 20.
const double kGutter = 16;
const double kGap = 8;
const double kSectionGap = 20;
const EdgeInsets kPaddingPage = EdgeInsets.symmetric(horizontal: kGutter);
const EdgeInsets kPaddingCard = EdgeInsets.all(14);

// Only paper sheets and floating bars cast a shadow; cards use a border.
const List<BoxShadow> kShadowPaper = [
  BoxShadow(color: Color(0x14161A2B), blurRadius: 10, offset: Offset(0, 3)),
  BoxShadow(color: Color(0x0A161A2B), blurRadius: 1, offset: Offset(0, 1)),
];

const List<BoxShadow> kShadowFloating = [
  BoxShadow(color: Color(0x1F161A2B), blurRadius: 24, offset: Offset(0, 8)),
];

// Text styles (font family comes from the app theme).
const TextStyle kTitleLarge = TextStyle(
    fontSize: 26, fontWeight: FontWeight.w700, color: kInk, height: 1.2);
const TextStyle kTitle = TextStyle(
    fontSize: 20, fontWeight: FontWeight.w700, color: kInk, height: 1.25);
const TextStyle kSectionTitle = TextStyle(
    fontSize: 17, fontWeight: FontWeight.w700, color: kInk, height: 1.3);
const TextStyle kBody =
    TextStyle(fontSize: 14, color: kTextSecondary, height: 1.45);
const TextStyle kLabel = TextStyle(
    fontSize: 13, fontWeight: FontWeight.w600, color: kInk, height: 1.3);
const TextStyle kCaption = TextStyle(
    fontSize: 12, fontWeight: FontWeight.w500, color: kTextMuted, height: 1.35);

class AppTheme {
  static BoxDecoration cardDecoration({double radius = kRadiusLg}) =>
      BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(radius),
      );

  /// Selected state: tint fill, never an outline.
  static BoxDecoration selectedDecoration({double radius = kRadiusLg}) =>
      BoxDecoration(
        color: kPrimarySoft,
        borderRadius: BorderRadius.circular(radius),
      );

  static InputDecoration inputDecoration({
    required String label,
    String? hint,
    bool isRequired = false,
    IconData? prefixIcon,
  }) =>
      InputDecoration(
        labelText: isRequired ? '$label *' : label,
        hintText: hint,
        labelStyle: const TextStyle(color: kTextSecondary, fontSize: 14),
        floatingLabelStyle: const TextStyle(
            color: kPrimary, fontSize: 14, fontWeight: FontWeight.w600),
        hintStyle: const TextStyle(color: kTextMuted, fontSize: 14),
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: kTextMuted, size: 20)
            : null,
        filled: true,
        fillColor: kCardWhite,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(kRadiusMd),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(kRadiusMd),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(kRadiusMd),
          borderSide: const BorderSide(color: kPrimary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(kRadiusMd),
          borderSide: const BorderSide(color: kError),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(kRadiusMd),
          borderSide: const BorderSide(color: kError, width: 1.5),
        ),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
      );

  /// The one primary action of a screen. [onTap] null renders it disabled.
  static Widget primaryButton({
    required String label,
    required VoidCallback? onTap,
    IconData? icon,
    double? width = double.infinity,
  }) {
    return SizedBox(
      width: width,
      height: 50,
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: kPrimary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: kSurfaceVariant,
          disabledForegroundColor: kTextMuted,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(kRadiusMd)),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20),
              const SizedBox(width: 8),
            ],
            Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }

  /// Secondary action next to or below a [primaryButton].
  static Widget secondaryButton({
    required String label,
    required VoidCallback? onTap,
    IconData? icon,
    double? width = double.infinity,
    Color color = kPrimaryDark,
  }) {
    return SizedBox(
      width: width,
      height: 50,
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          foregroundColor: color,
          backgroundColor: kPrimarySoft,
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(kRadiusMd)),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20),
              const SizedBox(width: 8),
            ],
            Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }

  /// White app bar with a left-aligned ink title and a hairline bottom border.
  static PreferredSizeWidget modernAppBar({
    required String title,
    List<Widget>? actions,
    bool centerTitle = false,
    bool showBack = false,
    BuildContext? context,
    PreferredSizeWidget? bottom,
  }) {
    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: centerTitle,
      backgroundColor: kSurface,
      surfaceTintColor: Colors.transparent,
      foregroundColor: kInk,
      titleSpacing: showBack ? 0 : kGutter,
      title: Text(
        title,
        style: const TextStyle(
            color: kInk, fontWeight: FontWeight.w700, fontSize: 18),
      ),
      leading: showBack && context != null
          ? IconButton(
              tooltip: 'Kembali',
              onPressed: () => Navigator.pop(context),
              icon: const Icon(LucideIcons.arrowLeft, color: kInk, size: 22),
            )
          : null,
      iconTheme: const IconThemeData(color: kInk),
      actions: actions,
      bottom: bottom,
    );
  }

  static Future<void> showModernBottomSheet({
    required BuildContext context,
    required Widget child,
  }) {
    return showModalBottomSheet<void>(
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      context: context,
      builder: (BuildContext context) {
        final sheet = Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Container(
            padding: const EdgeInsets.fromLTRB(kGutter, 10, kGutter, 20),
            decoration: const BoxDecoration(
              color: kCardWhite,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(kRadiusXl),
                topRight: Radius.circular(kRadiusXl),
              ),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 36,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: kBorder,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  child,
                ],
              ),
            ),
          ),
        );
        if (!kIsWeb) return sheet;
        // Web: the barrier lies over the HTML editor iframe, which swallows
        // its taps, so the sheet fills the screen with its own tap-to-close
        // area, all inside a PointerInterceptor that keeps the iframe from
        // taking taps/focus. PointerInterceptor is a no-op on mobile.
        return PointerInterceptor(
          child: Column(
            children: [
              Expanded(
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => Navigator.pop(context),
                ),
              ),
              sheet,
            ],
          ),
        );
      },
    );
  }

  static Widget avatarInitial(String name, {double size = 44}) {
    final initial = name.trim().isNotEmpty ? name.trim()[0].toUpperCase() : '?';
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: kPrimarySoft,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Text(
        initial,
        style: TextStyle(
          color: kPrimaryDark,
          fontWeight: FontWeight.w700,
          fontSize: size * 0.4,
        ),
      ),
    );
  }

  /// Heading for a group of form fields or settings.
  static Widget sectionHeader({
    required String title,
    String? subtitle,
    EdgeInsetsGeometry padding = const EdgeInsets.only(bottom: 8),
  }) {
    return Padding(
      padding: padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: kSectionTitle),
          if (subtitle != null) ...[
            const SizedBox(height: 2),
            Text(subtitle, style: kCaption),
          ],
        ],
      ),
    );
  }
}

/// Solid "Premium" label for premium templates and features.
class PremiumBadge extends StatelessWidget {
  final bool compact;
  const PremiumBadge({super.key, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: compact ? 6 : 8, vertical: compact ? 2 : 3),
      decoration: BoxDecoration(
        color: kPremium,
        borderRadius: BorderRadius.circular(kRadiusSm - 2),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.crown, size: compact ? 10 : 12, color: kInk),
          const SizedBox(width: 4),
          Text(
            'Premium',
            style: TextStyle(
              color: kInk,
              fontSize: compact ? 10 : 11,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

/// A miniature letter sheet: the visual stand-in for a template or a saved
/// letter. [lines] varies the "body text" so neighbouring sheets differ.
class PaperThumbnail extends StatelessWidget {
  final double width;
  final int seed;
  final bool withKop;
  const PaperThumbnail({
    super.key,
    this.width = 56,
    this.seed = 0,
    this.withKop = false,
  });

  @override
  Widget build(BuildContext context) {
    final height = width * 1.38;
    final unit = width / 56;
    const lengths = [1.0, 0.92, 0.97, 0.6, 1.0, 0.85, 0.95, 0.5];
    Widget line(double f, {double h = 2.2, Color c = const Color(0xFFCDD1DB)}) =>
        FractionallySizedBox(
          widthFactor: f,
          alignment: Alignment.centerLeft,
          child: Container(
            height: h * unit,
            margin: EdgeInsets.only(bottom: 3 * unit),
            decoration: BoxDecoration(
              color: c,
              borderRadius: BorderRadius.circular(1),
            ),
          ),
        );
    return Container(
      width: width,
      height: height,
      padding: EdgeInsets.fromLTRB(7 * unit, 8 * unit, 7 * unit, 6 * unit),
      decoration: BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(kRadiusPaper * unit.clamp(0.6, 1)),
        boxShadow: kShadowPaper,
      ),
      child: ClipRect(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (withKop) ...[
              Center(child: line(0.7, h: 3, c: kInk.withValues(alpha: 0.55))),
              Container(
                  height: 1 * unit,
                  color: kInk.withValues(alpha: 0.55),
                  margin: EdgeInsets.only(bottom: 4 * unit)),
            ] else
              Center(child: line(0.55, h: 3, c: kInk.withValues(alpha: 0.55))),
            SizedBox(height: 2 * unit),
            for (var i = 0; i < 6; i++)
              line(lengths[(i + seed) % lengths.length]),
            const Spacer(),
            Align(
              alignment: Alignment.centerRight,
              child: SizedBox(
                width: width * 0.3,
                child: line(1, c: kPrimary.withValues(alpha: 0.55)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Empty or error state for a list: icon, title, one sentence, one action.
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;
  final Color iconColor;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
    this.actionLabel,
    this.onAction,
    this.iconColor = kPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: iconColor == kError ? kErrorSoft : kPrimarySoft,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: iconColor, size: 28),
          ),
          const SizedBox(height: 16),
          Text(title, style: kSectionTitle, textAlign: TextAlign.center),
          const SizedBox(height: 6),
          Text(message, style: kBody, textAlign: TextAlign.center),
          if (actionLabel != null && onAction != null) ...[
            const SizedBox(height: 20),
            AppTheme.primaryButton(
                label: actionLabel!, onTap: onAction, width: null),
          ],
        ],
      ),
    );
  }
}

/// Grey placeholder block for skeleton loading states.
class SkeletonBox extends StatelessWidget {
  final double? width;
  final double height;
  final double radius;
  const SkeletonBox(
      {super.key, this.width, required this.height, this.radius = kRadiusSm});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: kSurfaceVariant,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
