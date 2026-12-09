import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';

// Design tokens for the "Kertas & tinta" look. Rationale and usage rules:
// docs/DESIGN.md.

// Ink and paper in the brand's hue. The canvas is a paper white tinted toward
// the logo's blue, text is a deep navy ink, and the logo blue is the one
// strong colour (buttons, icons, active states).
const Color kInk = Color(0xFF161A2B);
const Color kTextPrimary = kInk;
const Color kTextSecondary = Color(0xFF4A5068);
// 4.5:1 or better on kSurface, kSurfaceVariant and kPremiumSoft.
const Color kTextMuted = Color(0xFF646A80);

// Canvas of every screen.
const Color kSurface = Color(0xFFF8F8FC);
// Sunken fill: search field, inputs, chips, grouped blocks. Never outlined.
const Color kSurfaceVariant = Color(0xFFEEEFF8);
// Pure white is reserved for paper: letter previews and thumbnails.
const Color kCardWhite = Color(0xFFFFFFFF);
// Hairline between rows of a list. Not for outlining boxes.
const Color kBorder = Color(0xFFE4E5F0);

// Brand: the blue of the logo's T stroke. Primary buttons, row icons, links,
// switches, checkmarks and the selected tab. Never a fill for big areas.
const Color kPrimary = Color(0xFF3B3FE6);
const Color kPrimaryDark = Color(0xFF2A2DB8);
const Color kPrimarySoft = Color(0xFFEBEBFC);
// The logo's violet end. Only next to the logo.
const Color kViolet = Color(0xFF8B3DF5);

// Premium. Text on kPremiumSoft is kPremiumText.
const Color kPremium = Color(0xFFE0A800);
const Color kPremiumSoft = Color(0xFFFBF1D3);
const Color kPremiumText = Color(0xFF6E4B00);

// Status.
const Color kSuccess = Color(0xFF1E7A4F);
const Color kSuccessSoft = Color(0xFFE4F1E8);
const Color kError = Color(0xFFB42318);
const Color kErrorSoft = Color(0xFFFBE8E6);
const Color kWarning = Color(0xFF8A5300);

// Serif for headings, matching the Times-like body of the letters themselves.
// Bundled in assets/fonts (weights 500, 600, 700).
const String kSerif = 'Newsreader';

// Radii: paper is almost square, controls are soft but not bubbly.
const double kRadiusPaper = 3.0;
const double kRadiusSm = 6.0;
const double kRadiusMd = 10.0;
const double kRadiusLg = 14.0;
const double kRadiusXl = 18.0;
const double kRadiusFull = 50.0;

// 4pt grid. Page gutter 20, gap inside a group 8, between groups 24.
const double kGutter = 20;
const double kGap = 8;
const double kSectionGap = 24;
const EdgeInsets kPaddingPage = EdgeInsets.symmetric(horizontal: kGutter);
const EdgeInsets kPaddingCard = EdgeInsets.all(14);

// Only paper casts a shadow (it lies on the desk); floating bars get one too.
const List<BoxShadow> kShadowPaper = [
  BoxShadow(color: Color(0x14161A2B), blurRadius: 8, offset: Offset(0, 2)),
  BoxShadow(color: Color(0x0F161A2B), blurRadius: 1, offset: Offset(0, 0.5)),
];

const List<BoxShadow> kShadowFloating = [
  BoxShadow(color: Color(0x1A161A2B), blurRadius: 20, offset: Offset(0, 6)),
];

// Text styles. Headings are serif; everything else uses the theme's sans.
// Display: the large title at the top of a tab or a key screen.
const TextStyle kDisplay = TextStyle(
    fontFamily: kSerif,
    fontSize: 32,
    fontWeight: FontWeight.w600,
    color: kInk,
    height: 1.12,
    letterSpacing: -0.4);
const TextStyle kTitleLarge = TextStyle(
    fontFamily: kSerif,
    fontSize: 26,
    fontWeight: FontWeight.w600,
    color: kInk,
    height: 1.18,
    letterSpacing: -0.2);
const TextStyle kTitle = TextStyle(
    fontFamily: kSerif,
    fontSize: 21,
    fontWeight: FontWeight.w600,
    color: kInk,
    height: 1.22);
const TextStyle kSectionTitle = TextStyle(
    fontFamily: kSerif,
    fontSize: 19,
    fontWeight: FontWeight.w600,
    color: kInk,
    height: 1.25);
const TextStyle kBody =
    TextStyle(fontSize: 14, color: kTextSecondary, height: 1.5);
const TextStyle kLabel = TextStyle(
    fontSize: 15, fontWeight: FontWeight.w600, color: kInk, height: 1.3);
const TextStyle kCaption = TextStyle(
    fontSize: 13, fontWeight: FontWeight.w500, color: kTextMuted, height: 1.35);
// Small uppercase label above a group of rows ("SURAT", "BANTUAN").
const TextStyle kOverline = TextStyle(
    fontSize: 11.5,
    fontWeight: FontWeight.w700,
    color: kTextMuted,
    letterSpacing: 0.9,
    height: 1.2);

class AppTheme {
  /// Sunken block for grouping rows or a small panel. No border, no shadow.
  static BoxDecoration cardDecoration({double radius = kRadiusLg}) =>
      BoxDecoration(
        color: kSurfaceVariant,
        borderRadius: BorderRadius.circular(radius),
      );

  /// Selected state: brand tint fill, never an outline.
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
        labelStyle: const TextStyle(color: kTextMuted, fontSize: 14),
        floatingLabelStyle: const TextStyle(
            color: kPrimary, fontSize: 14, fontWeight: FontWeight.w600),
        hintStyle: const TextStyle(color: kTextMuted, fontSize: 14),
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: kTextMuted, size: 19)
            : null,
        filled: true,
        fillColor: kSurfaceVariant,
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
            const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      );

  /// The one primary action of a screen: brand blue. [onTap] null disables it.
  static Widget primaryButton({
    required String label,
    required VoidCallback? onTap,
    IconData? icon,
    double? width = double.infinity,
  }) {
    return SizedBox(
      width: width,
      height: 52,
      child: FilledButton(
        onPressed: onTap,
        style: FilledButton.styleFrom(
          backgroundColor: kPrimary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: kSurfaceVariant,
          disabledForegroundColor: kTextMuted,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(kRadiusMd)),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 19),
              const SizedBox(width: 8),
            ],
            Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }

  /// Secondary action next to or below a [primaryButton]: brand tint fill.
  static Widget secondaryButton({
    required String label,
    required VoidCallback? onTap,
    IconData? icon,
    double? width = double.infinity,
    Color color = kPrimaryDark,
  }) {
    return SizedBox(
      width: width,
      height: 52,
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          foregroundColor: color,
          backgroundColor: kPrimarySoft,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(kRadiusMd)),
          textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 19),
              const SizedBox(width: 8),
            ],
            Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
          ],
        ),
      ),
    );
  }

  /// App bar of a pushed screen: paper background, small sans title, Lucide
  /// back arrow. Tab roots use [PageTitle] in the body instead of a title.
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
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(
            color: kInk, fontWeight: FontWeight.w600, fontSize: 16.5),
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
            padding: const EdgeInsets.fromLTRB(kGutter, 10, kGutter, 16),
            decoration: const BoxDecoration(
              color: kSurface,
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
                    margin: const EdgeInsets.only(bottom: 14),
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

  /// Initial in a serif monogram, like the first letter of a signature.
  static Widget avatarInitial(String name, {double size = 40}) {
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
          fontFamily: kSerif,
          color: kPrimaryDark,
          fontWeight: FontWeight.w600,
          fontSize: size * 0.46,
          height: 1,
        ),
      ),
    );
  }

  /// Serif heading for a section, optional caption, optional trailing action.
  static Widget sectionHeader({
    required String title,
    String? subtitle,
    Widget? trailing,
    EdgeInsetsGeometry padding = const EdgeInsets.only(bottom: 8),
  }) {
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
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
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }

  /// Uppercase label above a group of rows.
  static Widget overline(String text,
      {EdgeInsetsGeometry padding =
          const EdgeInsets.fromLTRB(kGutter, kSectionGap, kGutter, 6)}) {
    return Padding(
      padding: padding,
      child: Text(text.toUpperCase(), style: kOverline),
    );
  }
}

/// Large serif title at the top of a tab root or key screen, with an optional
/// one-line caption and trailing widget (e.g. a Premium badge).
class PageTitle extends StatelessWidget {
  final String title;
  final String? caption;
  final Widget? trailing;
  final EdgeInsetsGeometry padding;

  const PageTitle({
    super.key,
    required this.title,
    this.caption,
    this.trailing,
    this.padding = const EdgeInsets.fromLTRB(kGutter, 8, kGutter, 16),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: kDisplay),
                if (caption != null) ...[
                  const SizedBox(height: 6),
                  Text(caption!, style: kBody),
                ],
              ],
            ),
          ),
          if (trailing != null) ...[
            const SizedBox(width: 12),
            trailing!,
          ],
        ],
      ),
    );
  }
}

/// A plain list row: no box, separated from its neighbours by [RowDivider].
/// Leading is usually a brand-blue icon (20) or a small [PaperThumbnail].
class PlainRow extends StatelessWidget {
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color titleColor;
  final EdgeInsetsGeometry padding;

  const PlainRow({
    super.key,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.titleColor = kInk,
    this.padding =
        const EdgeInsets.symmetric(horizontal: kGutter, vertical: 13),
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Padding(
          padding: padding,
          child: Row(
            children: [
              if (leading != null) ...[
                leading!,
                const SizedBox(width: 14),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: kLabel.copyWith(color: titleColor),
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: kCaption,
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[
                const SizedBox(width: 12),
                trailing!,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Hairline between [PlainRow]s. [indent] aligns it with the row's text.
class RowDivider extends StatelessWidget {
  final double indent;
  const RowDivider({super.key, this.indent = kGutter});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: indent, right: kGutter),
      child: const Divider(height: 1, thickness: 1, color: kBorder),
    );
  }
}

/// Chevron used as the trailing widget of a navigating row.
class RowChevron extends StatelessWidget {
  const RowChevron({super.key});

  @override
  Widget build(BuildContext context) {
    return const Icon(LucideIcons.chevronRight, size: 18, color: kTextMuted);
  }
}

/// "Premium" label for premium templates and features.
class PremiumBadge extends StatelessWidget {
  final bool compact;
  const PremiumBadge({super.key, this.compact = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: compact ? 6 : 8, vertical: compact ? 2 : 3),
      decoration: BoxDecoration(
        color: kPremiumSoft,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(LucideIcons.crown, size: compact ? 10 : 12, color: kPremiumText),
          const SizedBox(width: 4),
          Text(
            'Premium',
            style: TextStyle(
              color: kPremiumText,
              fontSize: compact ? 10 : 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}

/// A miniature letter sheet: the visual stand-in for a template or a saved
/// letter. [seed] varies the "body text" so neighbouring sheets differ.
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
    final height = width * 1.41;
    final unit = width / 56;
    const lengths = [1.0, 0.92, 0.97, 0.6, 1.0, 0.85, 0.95, 0.5];
    Widget line(double f,
            {double h = 2.0, Color c = const Color(0xFFD9DBE8)}) =>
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
        borderRadius: BorderRadius.circular(kRadiusPaper),
        boxShadow: kShadowPaper,
      ),
      child: ClipRect(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (withKop) ...[
              Center(child: line(0.7, h: 3, c: kInk.withValues(alpha: 0.7))),
              Container(
                  height: 1 * unit,
                  color: kInk.withValues(alpha: 0.7),
                  margin: EdgeInsets.only(bottom: 4 * unit)),
            ] else
              Center(child: line(0.5, h: 3, c: kInk.withValues(alpha: 0.7))),
            SizedBox(height: 2 * unit),
            for (var i = 0; i < 6; i++)
              line(lengths[(i + seed) % lengths.length]),
            const Spacer(),
            Align(
              alignment: Alignment.centerRight,
              child: SizedBox(
                width: width * 0.3,
                child: line(1, c: kPrimary.withValues(alpha: 0.6)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Empty or error state for a list: icon, serif title, one sentence, one
/// action.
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
    this.iconColor = kTextMuted,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor, size: 30),
          const SizedBox(height: 14),
          Text(title, style: kTitle, textAlign: TextAlign.center),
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

/// Placeholder block for skeleton loading states.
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
