part of video_maestro;

class OptionsVisibilityControl extends Equatable{
  final bool showSpeedButton;
  final bool showFullScreenButton;
  final bool doubleTapToSeek;
  final bool holdToDoubleSpeed;
  final bool showCaptions;
  const OptionsVisibilityControl({
    this.showSpeedButton = true,
    this.showFullScreenButton = true,
    this.doubleTapToSeek = true,
    this.holdToDoubleSpeed = true,
    this.showCaptions = true,
  });

  @override
  List<Object?> get props => [
    showSpeedButton,
    showFullScreenButton,
    doubleTapToSeek,
    holdToDoubleSpeed,
    showCaptions,
  ];
}