import 'package:flutter/material.dart';
import 'package:overlay_loading_progress/overlay_loading_progress.dart';
import 'package:terator/core/styles.dart';

class LoadingOverlay {
  static void show(BuildContext context) {
    OverlayLoadingProgress.start(
      context,
      barrierDismissible: false,
      barrierColor: kInk.withValues(alpha: 0.45),
      widget: Container(
        width: 72,
        height: 72,
        padding: const EdgeInsets.all(22),
        decoration: BoxDecoration(
          color: kCardWhite,
          borderRadius: BorderRadius.circular(kRadiusLg),
        ),
        child: const CircularProgressIndicator(
          color: kPrimary,
          strokeWidth: 3,
        ),
      ),
    );
  }

  static void hide() {
    OverlayLoadingProgress.stop();
  }
}
