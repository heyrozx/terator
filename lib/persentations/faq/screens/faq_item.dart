import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/styles.dart';

/// One question of the FAQ: a row that opens in place. The screen stacks
/// items in one white card with dividers between them.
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
    return Material(
      color: Colors.transparent,
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        minTileHeight: 56,
        tilePadding:
            const EdgeInsets.symmetric(horizontal: kGutter, vertical: 4),
        childrenPadding: const EdgeInsets.fromLTRB(kGutter, 0, 48, 18),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        expansionAnimationStyle: AnimationStyle(duration: duration),
        onExpansionChanged: (value) => setState(() => _expanded = value),
        trailing: AnimatedRotation(
          turns: _expanded ? 0.5 : 0,
          duration: duration,
          child:
              const Icon(LucideIcons.chevronDown, color: kTextMuted, size: 20),
        ),
        title: Text(widget.title, style: kLabel.copyWith(height: 1.4)),
        children: [
          Text(widget.description, style: kBody.copyWith(fontSize: 14.5)),
        ],
      ),
    );
  }
}
