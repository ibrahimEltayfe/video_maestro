import 'package:flutter/material.dart';
import 'package:video_maestro/video_maestro.dart';

import 'sheets/captions_bottom_sheet.dart';
import 'sheets/speed_bottom_sheet.dart';

class MaestroBottomSheets {
  static Future<void> openSpeedBottomSheet({
    required BuildContext context,
    required MaestroController controller,
    RouteSettings? routeSettings = const RouteSettings(name: "maestro-speed-bottom-sheet"),
  }) async {
    final bool wasPlaying = controller.isPlaying;

    if (wasPlaying) {
      controller.pause();
    }

    await showModalBottomSheet(
      context: context,
      requestFocus: false,
      isScrollControlled: true,
      routeSettings: routeSettings,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      constraints: BoxConstraints(
        minWidth: context.width,
        maxWidth: context.width,
      ),
      builder: (context) => SpeedBottomSheet(
        controller: controller,
      ),
    );

    if (wasPlaying) {
      controller.play();
    }
  }

  static Future<void> openCaptionsBottomSheet({
    required BuildContext context,
    required MaestroController controller,
    required List<CaptionData> captions,
    RouteSettings? routeSettings = const RouteSettings(name: "maestro-captions-bottom-sheet"),
  }) async {
    if (captions.isEmpty) return;

    if (captions.length == 1) {
      await controller.captionLoaderHelper.loadAndApply(captions.first);
      return;
    }

    final bool wasPlaying = controller.isPlaying;

    if (wasPlaying) {
      controller.pause();
    }

    await showModalBottomSheet(
      context: context,
      constraints: BoxConstraints(
        minWidth: context.width,
        maxWidth: context.width,
      ),
      routeSettings: routeSettings,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (sheetContext) => StatefulBuilder(
        builder: (ctx, _) => CaptionsBottomSheet(
          controller: controller,
          captions: captions,
          sheetContext: sheetContext,
        ),
      ),
    );

    if (wasPlaying) {
      controller.play();
    }
  }
}