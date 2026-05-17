part of video_maestro;

class MaestroSeekControlBar extends StatefulWidget {
  final MaestroController maestroController;
  const MaestroSeekControlBar({super.key, required this.maestroController,});

  @override
  State<MaestroSeekControlBar> createState() => _MaestroSeekControlBarState();
}

class _MaestroSeekControlBarState extends State<MaestroSeekControlBar> with SingleTickerProviderStateMixin{
  late final ValueNotifier<double?> _sliderTempValueNotifier = ValueNotifier(null);
  final GlobalKey _sliderKey = GlobalKey();

  @override
  void dispose() {
    _sliderTempValueNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final VideoMaestroTheme theme = Theme.of(context).extension<VideoMaestroTheme>()!;

    return StreamBuilder(
      stream: widget.maestroController.playerStateNotifier.stream,
      builder: (_, snapshot) {
        final state = snapshot.data;
        final videoController = widget.maestroController.playerController;

        if(state is VideoMaestroSuccessState){
          return ValueListenableBuilder(
              valueListenable: videoController,
              builder: (context,videoControls,child) {
                final videoLength = (videoControls.duration.inMilliseconds).toDouble();
                final double videoPosition = (videoControls.position.inMilliseconds.toDouble()).clamp(0, videoLength);

                final int duration = videoController.value.duration.inMilliseconds;

                int maxBuffering = 0;
                for (final DurationRange range in videoController.value.buffered) {
                  final int end = range.end.inMilliseconds;
                  if (end > maxBuffering) {
                    maxBuffering = end;
                  }
                }

                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    //SLIDER
                    Transform.translate(
                      offset: Offset(0, -4),
                      child: Stack(
                        fit: StackFit.passthrough,
                        alignment:  AlignmentDirectional.centerStart,
                        clipBehavior: Clip.none,

                        children: <Widget>[
                          LinearProgressIndicator(
                            value: 1,
                            valueColor: AlwaysStoppedAnimation<Color>(theme.seekBarTrackColor),
                            borderRadius: BorderRadiusDirectional.only(topStart: Radius.circular(10), bottomStart: Radius.circular(10)), //BorderRadius.all(Radius.circular(10)),
                            backgroundColor: Colors.transparent,
                          ),

                          LinearProgressIndicator(
                            value: (maxBuffering / duration).clamp(0, 1),
                            borderRadius: const BorderRadiusDirectional.only(topStart: Radius.circular(10), bottomStart: Radius.circular(10)), //BorderRadius.all(Radius.circular(10)),
                            valueColor: AlwaysStoppedAnimation<Color>(theme.seekBarBufferColor),
                            backgroundColor: Colors.transparent,
                          ),

                          MaestroSliderWidget(
                            key: _sliderKey,
                            overlayShape: SliderComponentShape.noOverlay,
                            sliderValue: videoPosition,
                            max: videoLength,
                            onChange: (value){
                              _sliderTempValueNotifier.value = value;
                            },
                            onChangeEnd: (value) async{
                              _sliderTempValueNotifier.value = null;

                              await widget.maestroController.seekTo(Duration(milliseconds: value.toInt()));

                              if(mounted){
                                await videoController.play();
                              }
                            },
                            onChangeStart: (value){
                              videoController.pause();
                            },
                          ),
                        ],
                      ),
                    ),

                    ValueListenableBuilder(
                      valueListenable: _sliderTempValueNotifier,
                      builder: (_, sliderTempValue, child) {
                        if(sliderTempValue == null){
                          return const SizedBox.shrink();
                        }

                        const double floatingTimeWidth = 50;

                        return PositionedDirectional(
                          top: -30,
                          start: (sliderTempValue * (_sliderKey.getSize().width / videoLength)).clamp(0, (MediaQuery.orientationOf(context) == Orientation.portrait ? context.width : context.height) - 40) - (floatingTimeWidth/2),
                          child: Container(
                            width: floatingTimeWidth,
                            decoration: BoxDecoration(
                              color: theme.floatingTimeBackgroundColor,
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: const [BoxShadow(color: Colors.black12, spreadRadius: 4, blurRadius: 4)],
                            ),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2
                            ),
                            child: FittedBox(
                              child: Text(
                                sliderTempValue.formatToDuration(),
                                style: theme.floatingTimeTextStyle,
                              ),
                            ),
                          ),
                        );
                      },
                    )
                  ],
                );
              }
          );
        }

        return const SizedBox(height: 6,);
      },
    );
  }
}

class MaestroSliderWidget extends StatefulWidget {
  final double max;
  final double sliderValue;
  final void Function(double value) onChange;
  final FutureOr<void> Function(double value)? onChangeEnd;
  final void Function(double value)? onChangeStart;
  final SliderComponentShape? overlayShape;
  final int? divisions;
  final double? thumbElevation;

  const MaestroSliderWidget({
    super.key,
    required this.max,
    required this.onChange,
    required this.sliderValue,
    this.onChangeEnd,
    this.onChangeStart,
    this.overlayShape, this.divisions, this.thumbElevation,
  });

  @override
  State<MaestroSliderWidget> createState() => _MaestroSliderWidgetState();
}

class _MaestroSliderWidgetState extends State<MaestroSliderWidget> {
  double? sliderTempValue;

  @override
  Widget build(BuildContext context) {
    final VideoMaestroTheme theme = Theme.of(context).extension<VideoMaestroTheme>()!;

    return SliderTheme(
      data: theme.sliderThemeData,
      child: Slider(
        value: sliderTempValue ?? widget.sliderValue.clamp(0, widget.max.toDouble()),
        max: widget.max.toDouble(),
        min: 0.0,
        onChanged: (value) {
          setState(() {
            sliderTempValue = value;
          });

          widget.onChange(value);
        },
        onChangeEnd: (value) async{
          if (widget.onChangeEnd != null) {
            await widget.onChangeEnd!(value);
          }

          sliderTempValue = null;
        },
        divisions: widget.divisions,
        onChangeStart: (value) {
          if (widget.onChangeStart != null) {
            widget.onChangeStart!(value);
          }
        },
      ),
    );
  }
}

