import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:pointer_interceptor/pointer_interceptor.dart';

// Design tokens for the Fluent 2 look (Microsoft's design language, as in
// Outlook, To Do and Office mobile). Rationale and usage rules: docs/DESIGN.md.

// Fluent neutral ramp: foreground 1/2/3.
const Color kInk = Color(0xFF242424);
const Color kTextPrimary = kInk;
const Color kTextSecondary = Color(0xFF424242);
// 4.5:1 or better on kSurface, kSurfaceVariant and white.
const Color kTextMuted = Color(0xFF616161);

// Canvas of every screen (Fluent neutral background 3).
const Color kSurface = Color(0xFFF5F5F5);
// Subtle fill: unselected chips, skeletons, the switch track.
const Color kSurfaceVariant = Color(0xFFEBEBEB);
// Cards, inputs, the search box, sheets and letter paper.
const Color kCardWhite = Color(0xFFFFFFFF);
// Divider between rows inside a card (Fluent stroke 2). Never a box outline.
const Color kBorder = Color(0xFFE0E0E0);

// Brand: the blue of the logo's T stroke, used where Fluent uses its brand
// colour: primary buttons, icons, the selected tab, links, focus underline.
const Color kPrimary = Color(0xFF3B3FE6);
const Color kPrimaryDark = Color(0xFF2A2DB8);
const Color kPrimarySoft = Color(0xFFEBEBFC);
// The logo's violet end. Only next to the logo.
const Color kViolet = Color(0xFF8B3DF5);

// Premium. Text on kPremiumSoft is kPremiumText.
const Color kPremium = Color(0xFFE0A800);
const Color kPremiumSoft = Color(0xFFFBF1D3);
const Color kPremiumText = Color(0xFF6E4B00);

// Status (Fluent shared status colours, darkened for 4.5:1 on white).
const Color kSuccess = Color(0xFF0E700E);
const Color kSuccessSoft = Color(0xFFF1FAF1);
const Color kError = Color(0xFFC50F1F);
const Color kErrorSoft = Color(0xFFFDF3F4);
const Color kWarning = Color(0xFF8A3707);

// Roboto, bundled under assets/fonts. Set as the theme font in main.dart;
// component TextStyles must name it explicitly (they don't inherit it).
const String kFontFamily = 'Roboto';

// Fluent corner radii: small controls 4, buttons/inputs 6, cards 8.
const double kRadiusPaper = 2.0;
const double kRadiusSm = 4.0;
const double kRadiusMd = 6.0;
const double kRadiusLg = 8.0;
const double kRadiusXl = 12.0;
const double kRadiusFull = 50.0;

// 4pt grid. Page gutter 16, gap inside a group 8, between groups 24.
const double kGutter = 16;
const double kGap = 8;
const double kSectionGap = 24;
const EdgeInsets kPaddingPage = EdgeInsets.symmetric(horizontal: kGutter);
const EdgeInsets kPaddingCard = EdgeInsets.all(12);

// Light, wide shadow that lifts a white card off the grey canvas.
const List<BoxShadow> kShadowCard = [
  BoxShadow(color: Color(0x0A000000), blurRadius: 2),
  BoxShadow(color: Color(0x0F101828), blurRadius: 16, offset: Offset(0, 4)),
];

// Letter paper keeps the same Fluent shadow as a card.
const List<BoxShadow> kShadowPaper = kShadowCard;

// Flyouts, toasts and the floating bottom bar.
const List<BoxShadow> kShadowFloating = [
  BoxShadow(color: Color(0x0D000000), blurRadius: 4),
  BoxShadow(color: Color(0x1A101828), blurRadius: 32, offset: Offset(0, 10)),
];

// Fluent type ramp (mobile). One family; hierarchy comes from size/weight.
const TextStyle kDisplay = TextStyle(
    fontSize: 28, fontWeight: FontWeight.w600, color: kInk, height: 1.28);
const TextStyle kTitleLarge = TextStyle(
    fontSize: 24, fontWeight: FontWeight.w600, color: kInk, height: 1.33);
const TextStyle kTitle = TextStyle(
    fontSize: 20, fontWeight: FontWeight.w600, color: kInk, height: 1.3);
const TextStyle kSectionTitle = TextStyle(
    fontSize: 16, fontWeight: FontWeight.w600, color: kInk, height: 1.37);
const TextStyle kBody =
    TextStyle(fontSize: 14, color: kTextSecondary, height: 1.43);
// List item primary text: Fluent uses regular weight, not bold.
const TextStyle kLabel = TextStyle(
    fontSize: 16, fontWeight: FontWeight.w400, color: kInk, height: 1.37);
const TextStyle kCaption = TextStyle(
    fontSize: 13, fontWeight: FontWeight.w400, color: kTextMuted, height: 1.38);
// Header above a group of cards ("Surat", "Bantuan"): Fluent subtitle 2.
const TextStyle kOverline = TextStyle(
    fontSize: 14, fontWeight: FontWeight.w600, color: kTextMuted, height: 1.43);

class AppTheme {
  /// Fluent card: white, radius 8, shadow 4. No border.
  static BoxDecoration cardDecoration({double radius = kRadiusLg}) =>
      BoxDecoration(
        color: kCardWhite,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: kShadowCard,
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
        // Brand colour only while the field is focused; muted otherwise.
        floatingLabelStyle: WidgetStateTextStyle.resolveWith(
          (states) => TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: states.contains(WidgetState.error)
                ? kError
                : states.contains(WidgetState.focused)
                    ? kPrimary
                    : kTextSecondary,
          ),
        ),
        hintStyle: const TextStyle(color: kTextMuted, fontSize: 14),
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: kTextMuted, size: 19)
            : null,
        filled: true,
        fillColor: kCardWhite,
        // Underline (not outline) borders keep the floating label inside
        // the filled box instead of lifting it above the field's edge.
        border: const UnderlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(kRadiusMd)),
          borderSide: BorderSide.none,
        ),
        enabledBorder: const UnderlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(kRadiusMd)),
          borderSide: BorderSide.none,
        ),
        disabledBorder: const UnderlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(kRadiusMd)),
          borderSide: BorderSide.none,
        ),
        // Fluent's focus cue: a brand underline, not a full outline.
        focusedBorder: const UnderlineInputBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(kRadiusMd)),
          borderSide: BorderSide(color: kPrimary, width: 2),
        ),
        errorBorder: const UnderlineInputBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(kRadiusMd)),
          borderSide: BorderSide(color: kError, width: 2),
        ),
        focusedErrorBorder: const UnderlineInputBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(kRadiusMd)),
          borderSide: BorderSide(color: kError, width: 2),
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
      height: 48,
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
          textStyle: const TextStyle(
              fontFamily: kFontFamily,
              fontSize: 15,
              fontWeight: FontWeight.w600),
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
      height: 48,
      child: TextButton(
        onPressed: onTap,
        style: TextButton.styleFrom(
          foregroundColor: color,
          backgroundColor: kPrimarySoft,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(kRadiusMd)),
          textStyle: const TextStyle(
              fontFamily: kFontFamily,
              fontSize: 15,
              fontWeight: FontWeight.w600),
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

  /// App bar of a pushed screen: canvas background, semibold 18 title, Lucide
  /// back arrow. Tab roots use [PageTitle] in the body instead of a title.
  static PreferredSizeWidget modernAppBar({
    required String title,
    List<Widget>? actions,
    bool centerTitle = false,
    bool showBack = false,
    BuildContext? context,
    PreferredSizeWidget? bottom,
    VoidCallback? onTitleTap,
  }) {
    final titleText = Text(
      title,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: const TextStyle(
          color: kInk, fontWeight: FontWeight.w600, fontSize: 18),
    );
    return AppBar(
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: centerTitle,
      backgroundColor: kSurface,
      surfaceTintColor: Colors.transparent,
      foregroundColor: kInk,
      titleSpacing: showBack ? 0 : kGutter,
      title: onTitleTap == null
          ? titleText
          : GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onTitleTap,
              // The chevron hints that the (possibly cut) title opens more.
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(child: titleText),
                  const SizedBox(width: 4),
                  const Icon(LucideIcons.chevronDown,
                      color: kTextMuted, size: 18),
                ],
              ),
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

  static Future<T?> showModernBottomSheet<T>({
    required BuildContext context,
    required Widget child,
  }) {
    return showModalBottomSheet<T>(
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

  /// Fluent persona avatar: initial on a brand tint circle.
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
          color: kPrimaryDark,
          fontWeight: FontWeight.w600,
          fontSize: size * 0.42,
          height: 1,
        ),
      ),
    );
  }

  /// Heading for a section, optional caption, optional trailing action.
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

  /// Fluent list section header above a card of rows.
  static Widget overline(String text,
      {EdgeInsetsGeometry padding =
          const EdgeInsets.fromLTRB(kGutter + 4, kSectionGap, kGutter, 8)}) {
    return Padding(
      padding: padding,
      child: Text(text, style: kOverline),
    );
  }
}

/// Large title at the top of a tab root or key screen, with an optional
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

/// Fluent list item. Put rows inside a [CardGroup], separated by
/// [RowDivider]. Leading is usually a brand-blue icon (20), an avatar or a
/// small [PaperThumbnail].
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
        const EdgeInsets.symmetric(horizontal: kGutter, vertical: 12),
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
                const SizedBox(width: 16),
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

/// Divider between [PlainRow]s. [indent] aligns it with the row's text;
/// inside a [CardGroup] it runs to the card's right edge ([endIndent] 0).
class RowDivider extends StatelessWidget {
  final double indent;
  final double endIndent;
  const RowDivider({super.key, this.indent = kGutter, this.endIndent = 0});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: indent, right: endIndent),
      child: const Divider(height: 1, thickness: 1, color: kBorder),
    );
  }
}

/// Fluent card holding a group of [PlainRow]s: white, radius 8, shadow 4,
/// inset by the page gutter. Ink ripples are clipped to the card.
class CardGroup extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsetsGeometry margin;

  const CardGroup({
    super.key,
    required this.children,
    this.margin = const EdgeInsets.symmetric(horizontal: kGutter),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: margin,
      decoration: AppTheme.cardDecoration(),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(kRadiusLg),
        child: Material(
          type: MaterialType.transparency,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: children,
          ),
        ),
      ),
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
            {double h = 2.0, Color c = const Color(0xFFE0E0E0)}) =>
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

/// Empty or error state for a list: icon, title, one sentence, one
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
