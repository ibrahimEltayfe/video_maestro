import 'package:flutter/material.dart';
import 'package:video_maestro/src/config/theme/video_maestro_theme.dart';

class VideoMaestroThemeOverrider extends StatelessWidget {
  final VideoMaestroTheme Function(bool isDarkTheme, VideoMaestroTheme current) data;
  final Widget child;
  const VideoMaestroThemeOverrider({super.key, required this.data, required this.child});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Theme(
      data: theme.copyWith(
        extensions: {
          ...theme.extensions,
          VideoMaestroTheme: data(
            theme.brightness == Brightness.dark,
            theme.extension<VideoMaestroTheme>()!,
          ),
        }.values
      ),
      child: child,
    );
  }
}
