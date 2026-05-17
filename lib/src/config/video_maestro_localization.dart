part of video_maestro;

class VideoMaestroLocalization {
  final String errorPlayingVideo;
  final String couldNotLoadVideo;
  final String playbackSpeed;
  final String removeCaption;
  final String done;

  const VideoMaestroLocalization({
    required this.errorPlayingVideo,
    required this.couldNotLoadVideo,
    required this.playbackSpeed,
    required this.removeCaption,
    required this.done,
  });

  static const Map<String, VideoMaestroLocalization> _localizations = {
    'en': VideoMaestroLocalization(
      errorPlayingVideo: 'Error playing the video',
      couldNotLoadVideo: 'Could not load the video',
      playbackSpeed: 'Playback',
      done: 'Done',
      removeCaption: 'Remove Caption',
    ),
    'ar': VideoMaestroLocalization(
      errorPlayingVideo: 'حدث خطأ في تشغيل الفيديو',
      couldNotLoadVideo: 'لم نتمكن من تحميل الفيديو',
      playbackSpeed: 'سرعة التشغيل',
      done: 'تم',
      removeCaption: "إزالة الوصف"
    ),
  };

  static VideoMaestroLocalization of(BuildContext context) {
    Locale locale = Localizations.localeOf(context);
    return _localizations[locale.languageCode] ?? _localizations['en']!;
  }
}
