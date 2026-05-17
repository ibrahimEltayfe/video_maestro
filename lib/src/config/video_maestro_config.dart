part of video_maestro;

class VideoMaestroConfig {
  final List<Widget>? extraBottomButtons;
  final List<Widget>? onVideoWidgets;
  final Widget bufferLoader;
  final List<CaptionData>? captions;
  final OptionsVisibilityControl optionsVisibility;
  final int? doubleTapSeekTime;
  const VideoMaestroConfig({
    this.extraBottomButtons,
    this.onVideoWidgets,
    this.bufferLoader = const CircularProgressIndicator(strokeWidth: 4,),
    this.captions,
    this.optionsVisibility = const OptionsVisibilityControl(),
    this.doubleTapSeekTime
  });
}

class CaptionData extends Equatable{
  final String name;
  final String path;
  final CaptionTypeEnum? type;
  const CaptionData({required this.name, required this.path, this.type});

  @override
  List<Object?> get props => [name, path, type];
}