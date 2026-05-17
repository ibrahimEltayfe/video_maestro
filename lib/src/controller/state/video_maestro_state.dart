part of video_maestro;

sealed class VideoMaestroState{}
final class VideoMaestroInitialState extends VideoMaestroState{}
final class VideoMaestroLoadingState extends VideoMaestroState{}
final class VideoMaestroSuccessState extends VideoMaestroState{}
final class VideoMaestroFailureState extends VideoMaestroState{
  final String? message;
  VideoMaestroFailureState([this.message]);
}
