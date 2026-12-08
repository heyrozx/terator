import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/styles.dart';

class FaqItem extends StatefulWidget {
  final String title;
  final String description;

  const FaqItem({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  State<FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<FaqItem> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    final duration =
        reduceMotion ? Duration.zero : const Duration(milliseconds: 200);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      clipBehavior: Clip.antiAlias,
      decoration: AppTheme.cardDecoration(radius: kRadiusMd),
      child: Material(
        color: Colors.transparent,
        child: ExpansionTile(
          shape: const Border(),
          collapsedShape: const Border(),
          minTileHeight: 56,
          tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          expandedCrossAxisAlignment: CrossAxisAlignment.start,
          expansionAnimationStyle: AnimationStyle(duration: duration),
          onExpansionChanged: (value) => setState(() => _expanded = value),
          trailing: AnimatedRotation(
            turns: _expanded ? 0.5 : 0,
            duration: duration,
            child: Icon(LucideIcons.chevronDown,
                color: _expanded ? kPrimary : kTextMuted, size: 20),
          ),
          title: Text(
            widget.title,
            style: const TextStyle(
              color: kInk,
              fontSize: 15,
              fontWeight: FontWeight.w600,
              height: 1.35,
            ),
          ),
          children: [
            Text(widget.description, style: kBody),
          ],
        ),
      ),
    );
  }
}
