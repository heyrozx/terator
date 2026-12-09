import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:terator/core/styles.dart';

enum SnackbarType { success, warning, failure }

class CustomSnackbar {
  static void show(BuildContext context,
      {String? title,
      String? message,
      SnackbarType? type,
      Duration? duration}) {
    final snackBar = SnackBar(
      behavior: SnackBarBehavior.floating,
      // The SnackBar itself is transparent so the toast below can carry
      // Fluent's floating shadow, which SnackBar's elevation cannot.
      backgroundColor: Colors.transparent,
      elevation: 0,
      margin: const EdgeInsets.fromLTRB(kGutter, 0, kGutter, 16),
      padding: EdgeInsets.zero,
      content: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: kInk,
          borderRadius: BorderRadius.circular(kRadiusLg),
          boxShadow: kShadowFloating,
        ),
        child: Row(
          crossAxisAlignment: title == null || message == null
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          children: [
            Icon(_icon(type), color: _color(type), size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (title != null)
                    Text(title,
                        style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            height: 1.35)),
                  if (title != null && message != null)
                    const SizedBox(height: 2),
                  if (message != null)
                    Text(message,
                        style: TextStyle(
                            color: title == null
                                ? Colors.white
                                : Colors.white.withValues(alpha: 0.85),
                            fontSize: 13,
                            height: 1.4)),
                ],
              ),
            ),
          ],
        ),
      ),
      duration: duration ?? const Duration(seconds: 3),
    );

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(snackBar);
  }
}

IconData _icon(SnackbarType? type) {
  switch (type) {
    case SnackbarType.success:
      return LucideIcons.circleCheck;
    case SnackbarType.warning:
      return LucideIcons.triangleAlert;
    case SnackbarType.failure:
    case null:
      return LucideIcons.circleAlert;
  }
}

// Status colours are the light "soft" tints because the snackbar is dark.
Color _color(SnackbarType? type) {
  switch (type) {
    case SnackbarType.success:
      return kSuccessSoft;
    case SnackbarType.warning:
      return kPremium;
    case SnackbarType.failure:
    case null:
      return kErrorSoft;
  }
}
