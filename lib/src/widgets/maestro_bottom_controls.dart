part of video_maestro;

class MaestroBottomControls extends StatefulWidget {
  final MaestroController controller;
  final VideoMaestroConfig config;
  final VideoMaestroConfig? fullScreenConfig;
  final bool isFullScreen;

  const MaestroBottomControls({
    super.key,
    required this.controller,
    required this.config,
    required this.fullScreenConfig,
    required this.isFullScreen,
  });

  @override
  State<MaestroBottomControls> createState() => _MaestroBottomControlsState();
}

class _MaestroBottomControlsState extends State<MaestroBottomControls> {
  @override
  Widget build(BuildContext context) {
    final VideoMaestroTheme theme = Theme.of(context).extension<VideoMaestroTheme>()!;
    final captions = widget.config.captions;
    final hasCaptions = captions != null && captions.isNotEmpty;

    return GestureDetector(
      onTap: () {},
      onHorizontalDragStart: (_) {},
      onHorizontalDragUpdate: (_) {},
      onHorizontalDragEnd: (_) {},
      behavior: HitTestBehavior.opaque,
      child: Container(
        padding: EdgeInsets.only(
          right: 16,
          left: 16,
          bottom: widget.isFullScreen ? context.safeAreaPadding.bottom : 0,
        ),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: theme.controlsBarGradient,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Directionality(
              textDirection: TextDirection.ltr,
              child: MaestroSeekControlBar(maestroController: widget.controller),
            ),

            const SizedBox(height: 2),

            Flexible(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  MaestroPlayPauseButton(
                    videoPlayerController: widget.controller.playerController,
                  ),

                  const SizedBox(width: 4),

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: MaestroTimeView(
                        videoPlayerController: widget.controller.playerController,
                      ),
                    ),
                  ),

                  // CAPTION BUTTON
                  if (widget.config.optionsVisibility.showCaptions && hasCaptions)
                    GestureDetector(
                      onTap: () => MaestroBottomSheets.openCaptionsBottomSheet(
                        context: context,
                        controller: widget.controller,
                        captions: captions,
                      ),
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(bottom: 12, end: 12, start: 4),
                        child: StreamBuilder(
                          stream: widget.controller.captionLoaderHelper.activeCaptionNotifier,
                          builder: (context, snapshot) {
                            return Icon(
                              snapshot.data == null
                                ? Icons.closed_caption_off
                                : Icons.closed_caption_off_rounded,
                              color: theme.iconColor,
                              size: theme.iconSize,
                            );
                          }
                        ),
                      ),
                    ),

                  // SPEED BUTTON
                  if (widget.config.optionsVisibility.showSpeedButton)
                    GestureDetector(
                      onTap: () {
                        MaestroBottomSheets.openSpeedBottomSheet(
                          context: context,
                          controller: widget.controller,
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(bottom: 12, end: 4, start: 4),
                        child: Icon(Icons.speed, color: theme.iconColor, size: theme.iconSize),
                      ),
                    ),

                  // FULL SCREEN BUTTON
                  if (widget.config.optionsVisibility.showFullScreenButton) ...[
                    const SizedBox(width: 4),

                    GestureDetector(
                      onTap: () {
                        if (widget.isFullScreen) {
                          Navigator.pop(context);
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => VideoMaestroFullScreen(
                                controller: widget.controller,
                                config: widget.fullScreenConfig ?? widget.config,
                              ),
                            ),
                          );
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsetsDirectional.only(bottom: 12, start: 8),
                        child: Icon(Icons.fullscreen, color: theme.iconColor, size: theme.iconSize),
                      ),
                    ),
                  ],

                  ...widget.config.extraBottomButtons ?? const [],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}