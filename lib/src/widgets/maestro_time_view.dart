part of video_maestro;

class MaestroTimeView extends StatelessWidget {
  final VideoPlayerController videoPlayerController;
  const MaestroTimeView({super.key, required this.videoPlayerController});

  @override
  Widget build(BuildContext context) {
    final VideoMaestroTheme theme = Theme.of(context).extension<VideoMaestroTheme>()!;

    return ValueListenableBuilder(
      valueListenable: videoPlayerController,
      builder: (context, value, child) {
        return RichText(
          text: TextSpan(
            text: "${value.position.formatToTime()} / ",
            style: theme.timePositionStyle,
            children: [
              TextSpan(
                text: value.duration.formatToTime(),
                style: theme.timeDurationStyle,
              )
            ]
          )
        );
      },
    );
  }
}
