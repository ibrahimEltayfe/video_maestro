import 'package:flutter/material.dart';
import 'package:video_maestro/video_maestro.dart';

class CaptionsBottomSheet extends StatelessWidget {
  const CaptionsBottomSheet({
    super.key,
    required this.controller,
    required this.captions,
    required this.sheetContext,
  });

  final MaestroController controller;
  final List<CaptionData> captions;
  final BuildContext sheetContext;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.only(
        top: 12,
        bottom: 16 + MediaQuery.paddingOf(context).bottom,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...captions.map((caption) {
            final isActive =
                controller.captionLoaderHelper.isActive(caption.path);
            final theme = Theme.of(context);
            return InkWell(
              onTap: () async {
                Navigator.pop(sheetContext);
                controller.captionLoaderHelper.loadAndApply(caption);
              },
              child: Container(
                width: MediaQuery.sizeOf(context).width,
                color: isActive
                    ? theme.primaryColor.withAlpha(30)
                    : Colors.transparent,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 20,
                  ),
                  child: Row(
                    children: [
                      Expanded(child: Text(caption.name)),
                      if (isActive)
                        Icon(Icons.check, size: 18, color: theme.primaryColor),
                    ],
                  ),
                ),
              ),
            );
          }),

          if (controller.captionLoaderHelper.activeCaptionNotifier.value !=
              null)
            InkWell(
              onTap: () async {
                Navigator.pop(sheetContext);
                controller.captionLoaderHelper.clearCaption();
              },
              child: SizedBox(
                width: MediaQuery.sizeOf(context).width,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 20,
                  ),
                  child: Text(
                    VideoMaestroLocalization.of(context).removeCaption,
                    style: TextStyle(color: Colors.red),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
