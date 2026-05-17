import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:video_maestro/video_maestro.dart';

class VideoMaestroTheme extends ThemeExtension<VideoMaestroTheme> {
  /// Background color behind the video
  final Color backgroundColor;

  // ── Captions ────────────────────────────────────────────
  /// Text style for closed‑caption text. If `null`, the default [ClosedCaption] style is used.
  final TextStyle? captionTextStyle;


  // ── Icons ───────────────────────────────────────────────
  /// Default colour used for all control icons (play/pause, speed, full‑screen, orientation, overlay).
  final Color iconColor;

  /// Size of the bottom‑bar icons (play/pause, speed, full‑screen).
  final double iconSize;

  // ── Seek overlay (double‑tap) ───────────────────────────
  /// Gradient colours for the seek overlay that appears on double‑tap.
  final List<Color> seekOverlayGradient;

  /// Colour of the forward/rewind icon inside the seek overlay.
  final Color seekOverlayIconColor;

  /// Size of the seek overlay icon.
  final double seekOverlayIconSize;

  // ── Controls bar ────────────────────────────────────────
  /// Gradient colours for the bottom controls overlay (top → bottom).
  final List<Color> controlsBarGradient;


  /// Speeds to show in the speed bottom sheet.
  final List<double> speeds;


  /// Top double speed badge view
  final Widget doubleSpeedBadgeView;

  // ── Seek / progress bar ─────────────────────────────────
  /// Colour of the total track bar.
  final Color seekBarTrackColor;

  /// Colour of the buffered portion.
  final Color seekBarBufferColor;

  final SliderThemeData sliderThemeData;

  // ── Time label ──────────────────────────────────────────
  /// Style for the current‑position part of the time label.
  final TextStyle timePositionStyle;

  /// Style for the total‑duration part of the time label.
  final TextStyle timeDurationStyle;

  /// Background colour of the floating time tooltip that follows the thumb.
  final Color floatingTimeBackgroundColor;

  /// Text style of the floating time tooltip.
  final TextStyle floatingTimeTextStyle;

  //to fall back to these orientations after entering full screen, because when entering full screen we add landscape orientations
  final List<DeviceOrientation> appPreferredOrientations;

  const VideoMaestroTheme({
    this.backgroundColor = Colors.black,
    this.captionTextStyle = const TextStyle(
      fontSize: 14,
      color: Colors.white,
    ),
    this.seekOverlayGradient = const [Colors.black12, Colors.black26],
    this.seekOverlayIconColor = Colors.white38,
    this.seekOverlayIconSize = 34,
    this.controlsBarGradient = const [
      Colors.black12,
      Colors.black54,
      Colors.black87,
    ],
    this.iconColor = Colors.white,
    this.iconSize = 26,
    this.speeds = const [0.25, 0.5, 0.75, 1, 1.25, 1.5, 1.75, 2],
    this.doubleSpeedBadgeView = const MaestroDoubleSpeedView(),
    this.seekBarTrackColor = Colors.black45,
    this.seekBarBufferColor = const Color(0x64757575),
    this.sliderThemeData = const SliderThemeData(
      trackHeight: 4,
      overlayColor: Colors.transparent,
      padding: EdgeInsets.zero,
      thumbShape: FlatThumbShape(thumbRadius: 8),
      inactiveTrackColor: Colors.white24
    ),
    this.timePositionStyle = const TextStyle(
      color: Colors.white,
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
    this.timeDurationStyle = const TextStyle(
      color: Color(0xDCFFFFFF),
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),


    this.floatingTimeBackgroundColor = Colors.black26,
    this.floatingTimeTextStyle = const TextStyle(
      fontSize: 12,
      color: Colors.white,
      fontWeight: FontWeight.w500,
    ),

    required this.appPreferredOrientations
  });

  @override
  VideoMaestroTheme copyWith({
    Color? backgroundColor,
    TextStyle? captionTextStyle,
    Color? iconColor,
    double? iconSize,
    List<Color>? seekOverlayGradient,
    Color? seekOverlayIconColor,
    double? seekOverlayIconSize,
    List<Color>? controlsBarGradient,
    List<double>? speeds,
    Widget? doubleSpeedBadgeView,
    Color? seekBarTrackColor,
    Color? seekBarBufferColor,
    SliderThemeData? sliderThemeData,
    TextStyle? timePositionStyle,
    TextStyle? timeDurationStyle,
    Color? floatingTimeBackgroundColor,
    TextStyle? floatingTimeTextStyle,
    List<DeviceOrientation>? appPreferredOrientations,
  }) {
    return VideoMaestroTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      captionTextStyle: captionTextStyle ?? this.captionTextStyle,
      iconColor: iconColor ?? this.iconColor,
      iconSize: iconSize ?? this.iconSize,
      seekOverlayGradient: seekOverlayGradient ?? this.seekOverlayGradient,
      seekOverlayIconColor: seekOverlayIconColor ?? this.seekOverlayIconColor,
      seekOverlayIconSize: seekOverlayIconSize ?? this.seekOverlayIconSize,
      controlsBarGradient: controlsBarGradient ?? this.controlsBarGradient,
      speeds: speeds ?? this.speeds,
      doubleSpeedBadgeView: doubleSpeedBadgeView ?? this.doubleSpeedBadgeView,
      seekBarTrackColor: seekBarTrackColor ?? this.seekBarTrackColor,
      seekBarBufferColor: seekBarBufferColor ?? this.seekBarBufferColor,
      sliderThemeData: sliderThemeData ?? this.sliderThemeData,
      timePositionStyle: timePositionStyle ?? this.timePositionStyle,
      timeDurationStyle: timeDurationStyle ?? this.timeDurationStyle,
      floatingTimeBackgroundColor: floatingTimeBackgroundColor ??
          this.floatingTimeBackgroundColor,
      floatingTimeTextStyle: floatingTimeTextStyle ??
          this.floatingTimeTextStyle,
      appPreferredOrientations: appPreferredOrientations ?? this.appPreferredOrientations
    );
  }

  @override
  VideoMaestroTheme lerp(covariant VideoMaestroTheme? other, double t) {
    if (other == null) return this;
    return VideoMaestroTheme(
      backgroundColor: Color.lerp(backgroundColor, other.backgroundColor, t)!,
      controlsBarGradient: _lerpColorList(
        controlsBarGradient,
        other.controlsBarGradient,
        t,
      ),
      iconColor: Color.lerp(iconColor, other.iconColor, t)!,
      iconSize: _lerpDouble(iconSize, other.iconSize, t),
      seekOverlayGradient: _lerpColorList(
        seekOverlayGradient,
        other.seekOverlayGradient,
        t,
      ),
      seekOverlayIconColor: Color.lerp(
        seekOverlayIconColor,
        other.seekOverlayIconColor,
        t,
      )!,
      seekOverlayIconSize: _lerpDouble(
        seekOverlayIconSize,
        other.seekOverlayIconSize,
        t,
      ),
      timePositionStyle: TextStyle.lerp(
        timePositionStyle,
        other.timePositionStyle,
        t,
      )!,
      timeDurationStyle: TextStyle.lerp(
        timeDurationStyle,
        other.timeDurationStyle,
        t,
      )!,
      seekBarTrackColor: Color.lerp(
        seekBarTrackColor,
        other.seekBarTrackColor,
        t,
      )!,
      seekBarBufferColor: Color.lerp(
        seekBarBufferColor,
        other.seekBarBufferColor,
        t,
      )!,
      floatingTimeBackgroundColor: Color.lerp(
        floatingTimeBackgroundColor,
        other.floatingTimeBackgroundColor,
        t,
      )!,
      floatingTimeTextStyle: TextStyle.lerp(
        floatingTimeTextStyle,
        other.floatingTimeTextStyle,
        t,
      )!,
      captionTextStyle: TextStyle.lerp(
        captionTextStyle,
        other.captionTextStyle,
        t,
      ),
      appPreferredOrientations: appPreferredOrientations,
      doubleSpeedBadgeView: doubleSpeedBadgeView,
      sliderThemeData: sliderThemeData,
      speeds: speeds
    );
  }

  static double _lerpDouble(double a, double b, double t) => a + (b - a) * t;

  static List<Color> _lerpColorList(List<Color> a, List<Color> b, double t) {
    final length = a.length < b.length ? a.length : b.length;
    return List.generate(length, (i) => Color.lerp(a[i], b[i], t)!);
  }
}


class FlatThumbShape extends SliderComponentShape {
  final double thumbRadius;

  const FlatThumbShape({this.thumbRadius = 6.0});

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    // This defines how much vertical space the thumb takes
    return Size.fromRadius(thumbRadius);
  }

  @override
  void paint(
      PaintingContext context,
      Offset center, {
        required Animation<double> activationAnimation,
        required Animation<double> enableAnimation,
        required bool isDiscrete,
        required TextPainter? labelPainter,
        required RenderBox parentBox,
        required SliderThemeData sliderTheme,
        required TextDirection textDirection,
        required double value,
        required double textScaleFactor,
        required Size sizeWithOverflow,
      }) {
    final Canvas canvas = context.canvas;
    final Paint paint = Paint()
      ..color = sliderTheme.thumbColor ?? Colors.white
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, thumbRadius, paint);
  }
}