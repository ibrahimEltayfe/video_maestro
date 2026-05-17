part of video_maestro;

class VideoMaestro extends StatefulWidget {
  final MaestroController controller;
  final VideoMaestroConfig config;
  final VideoMaestroConfig? fullScreenConfig;
  final bool isFullScreen;
  final void Function()? onTap;
  final void Function()? onLongPressUp;
  final void Function(LongPressStartDetails)? onLongPressStart;
  const VideoMaestro({
    super.key,
    required this.controller,
    this.config = const VideoMaestroConfig(),
    this.fullScreenConfig,

    // In case you want custom behavior
    this.onTap,
    this.onLongPressStart,
    this.onLongPressUp,
  }) : isFullScreen = false;

  const VideoMaestro.fullScreen({
    super.key,
    required this.controller,
    this.config = const VideoMaestroConfig(),
    this.onTap,
    this.onLongPressStart,
    this.onLongPressUp,
  }) : fullScreenConfig = null, isFullScreen = true;

  @override
  State<VideoMaestro> createState() => _VideoMaestroState();
}

class _VideoMaestroState extends State<VideoMaestro> {
  Orientation? deviceOrientation;

  late final SeekingHelper seekingHelper = SeekingHelper(
    maestroController: widget.controller,
    seekTime: widget.config.doubleTapSeekTime
  );

  bool isPlaying = true;
  final GlobalKey playerWidgetKey = GlobalKey();

  double? playBackValBeforeChange;
  bool isBuffering = false;
  bool hideControls = false;
  DateTime? lastPlayTime;

  VideoPlayerValue get vidPlayerValue => widget.controller.playerController.value;
  VideoPlayerController get videoPlayerController => widget.controller.playerController;

  @override
  void initState() {
    videoPlayerController.addListener(_playerListener);
    super.initState();
  }

  @override
  void didChangeDependencies() {
    if(MediaQuery.orientationOf(context) != deviceOrientation){
      setState(() {
        deviceOrientation = MediaQuery.orientationOf(context);
      });
    }

    super.didChangeDependencies();
  }

  @override
  void dispose() {
    videoPlayerController.removeListener(_playerListener);
    seekingHelper.dispose();
    super.dispose();
  }

  void _playerListener(){
    if(!mounted) return;

    //BUFFER
    if(vidPlayerValue.isBuffering != isBuffering){
      setState(() => isBuffering = vidPlayerValue.isBuffering);
    }

    // PLAY & PAUSE - HideControls
    if(vidPlayerValue.isPlaying){
      if(!hideControls && !isBuffering){
        lastPlayTime ??= DateTime.now();

        if(lastPlayTime != null && DateTime.now().difference(lastPlayTime!).inSeconds >= 3) {
          setState(() {
            hideControls = true;
            lastPlayTime = null;
          });
        }
      }

      if(!isPlaying){
        setState(() => isPlaying = !isPlaying);
      }
    }else{
      if(isPlaying){
        setState(() {
          lastPlayTime = null;
          hideControls = false;
          isPlaying = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final VideoMaestroTheme theme = Theme.of(context).extension<VideoMaestroTheme>()!;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final height = constraints.maxHeight;

        return ColoredBox(
          color: theme.backgroundColor,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onLongPressStart: widget.onLongPressStart ?? (details) {
              setState(() {
                playBackValBeforeChange = videoPlayerController.value.playbackSpeed;
              });
              videoPlayerController.setPlaybackSpeed(2);
            },
            onLongPressUp: widget.onLongPressUp ?? () {
              if(playBackValBeforeChange != null){
                videoPlayerController.setPlaybackSpeed(playBackValBeforeChange!);
                setState(() {
                  playBackValBeforeChange = null;
                });
              }
            },
            onTap: widget.onTap ?? () {
              if(widget.controller.playerStateNotifier.value is VideoMaestroFailureState){
                widget.controller.initialize();
                videoPlayerController.play();
                return;
              }

              if(vidPlayerValue.isPlaying){
                videoPlayerController.pause();
              }else {
                videoPlayerController.play();
              }
            },
            child: Stack(
              alignment: Alignment.center,
              children: [
                // VIDEO VIEW
                Center(
                  child: StreamBuilder(
                    stream: widget.controller.playerStateNotifier,
                    builder: (context, snapshot) {
                      switch(snapshot.data){
                        case null:
                        case VideoMaestroInitialState():
                          return const SizedBox();

                        case VideoMaestroLoadingState():
                          return CircularProgressIndicator();

                        case VideoMaestroSuccessState():
                          return AspectRatio(
                            key: playerWidgetKey,
                            aspectRatio: videoPlayerController.value.aspectRatio,
                            child: VideoPlayer(videoPlayerController)
                          );
                        case VideoMaestroFailureState state:
                          return Column(
                            spacing: 4,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(child: Text(state.message ?? VideoMaestroLocalization.of(context).couldNotLoadVideo)),

                              Icon(
                                Icons.refresh,
                                size: 20,
                              )
                            ],
                          );
                      }
                    }
                  ),
                ),

                //PLAY BUTTON OVERLAY
                if(isBuffering)
                  widget.config.bufferLoader
                else
                  AnimatedOpacity(
                    opacity: isPlaying ? 0 : 1,
                    duration: const Duration(milliseconds: 100),
                    curve: Curves.ease,
                    child: Icon(
                      Icons.play_arrow_rounded,
                      color: Colors.white38,
                      size: constraints.biggest.shortestSide * 0.2,
                      shadows: [
                        BoxShadow(
                          color: Colors.black12,
                          offset: const Offset(0, 2),
                          blurRadius: 4,
                        )
                      ],
                    ),
                  ),

                // SEEK BARS
                if(widget.config.optionsVisibility.doubleTapToSeek) ...[
                  // BACKWARD SEEK BUTTON
                  Positioned(
                      right: null,
                      left: 0,
                      child: _SeekVerticalBarView(
                        seekingHelper: seekingHelper,
                        value: SeekingType.backward,
                        width: deviceOrientation == Orientation.landscape ? height / 4.6 : width / 4.6,
                        height: playerWidgetKey.getSize().height,
                      )
                  ),

                  //FORWARD SEEK BUTTON
                  Positioned(
                      right: 0,
                      left: null,
                      child: _SeekVerticalBarView(
                        seekingHelper: seekingHelper,
                        value: SeekingType.forward,
                        height: playerWidgetKey.getSize().height,
                        width: deviceOrientation == Orientation.landscape ? height / 4.6  : width / 4.6,
                      )
                  ),
                ],

                // BOTTOM CONTROLS BAR
                Positioned(
                  bottom: 0,
                  width: width,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if(widget.config.optionsVisibility.showCaptions && (widget.config.captions?.isNotEmpty ?? false))
                        Flexible(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: ValueListenableBuilder(
                              valueListenable: widget.controller.playerController,
                              builder: (context, value, child) {
                                return ClosedCaption(
                                  text: value.caption.text,
                                  textStyle: theme.captionTextStyle,
                                );
                              },

                            ),
                          )
                        ),

                      AnimatedOpacity(
                        opacity: hideControls ? 0 : 1,
                        duration: const Duration(milliseconds: 220),
                        child: AnimatedSize(
                          duration: const Duration(milliseconds: 240),
                          curve: Curves.ease,
                          child: hideControls ?
                            const SizedBox()
                            : AbsorbPointer(
                                absorbing: hideControls,
                                child: MaestroBottomControls(
                                  controller: widget.controller,
                                  fullScreenConfig: widget.fullScreenConfig,
                                  config: widget.config,
                                  isFullScreen: widget.isFullScreen,
                                ),
                              ),
                        ),
                      ),
                    ],
                  ),
                ),

                //HOLD TO SEEK 2x
                if(widget.config.optionsVisibility.holdToDoubleSpeed)
                  if(playBackValBeforeChange != null)
                    Positioned(
                        top: 25,
                        child: theme.doubleSpeedBadgeView
                    ),

                ...widget.config.onVideoWidgets ?? const []
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SeekVerticalBarView extends StatelessWidget {
  final SeekingHelper seekingHelper;
  final SeekingType value;
  final double height;
  final double width;
  const _SeekVerticalBarView({super.key, required this.seekingHelper, required this.value, required this.height, required this.width, });

  @override
  Widget build(BuildContext context) {
    final VideoMaestroTheme theme = Theme.of(context).extension<VideoMaestroTheme>()!;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,

      onDoubleTapDown: (details) {
        seekingHelper.onDoubleTapDown(value);
      },
      child: ValueListenableBuilder(
        valueListenable: seekingHelper.seekingTypeNotifier,
        builder: (context, currentSeekType, child) {
          return AnimatedOpacity(
            duration: const Duration(milliseconds: 380),
            opacity: currentSeekType == value ? 1 : 0,
            child: currentSeekType != value
              ? SizedBox(width:width, height: height)
              : Container(
                  height: height,
                  width: width,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: theme.seekOverlayGradient
                    )
                  ),
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Column(
                      children: [
                        Icon(
                          value == SeekingType.forward ? Icons.fast_forward_rounded : Icons.fast_rewind_rounded,
                          color: theme.seekOverlayIconColor,
                          size: theme.seekOverlayIconSize,
                        ),

                        Text(
                          (value == SeekingType.forward ? "+" : "-")+seekingHelper.seekTime.toString(),
                          //todo: add text style in video theme
                          style: TextStyle(
                            fontWeight: FontWeight.w500,
                            color: theme.seekOverlayIconColor,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
          );
        }
      ),
    );
  }
}
