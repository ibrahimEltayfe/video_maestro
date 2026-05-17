import 'package:flutter/material.dart';
import 'package:video_maestro/video_maestro.dart';

class SpeedBottomSheet extends StatefulWidget {
  const SpeedBottomSheet({
    super.key,
    required this.controller,
  });

  final MaestroController controller;

  @override
  State<SpeedBottomSheet> createState() => _SpeedBottomSheetState();
}

class _SpeedBottomSheetState extends State<SpeedBottomSheet> {
  static const double _min = 0.25;
  static const double _max = 2.0;
  static const double _step = 0.05;

  late double _currentSpeed;

  @override
  void initState() {
    super.initState();
    _currentSpeed =
        widget.controller.playerController.value.playbackSpeed.clamp(_min, _max);
    _currentSpeed = _snap(_currentSpeed);
  }

  double _snap(double raw) {
    final steps = ((raw - _min) / _step).round();
    return double.parse((_min + steps * _step).toStringAsFixed(2));
  }

  String _label(double speed) {
    if (speed == speed.roundToDouble()) {
      return '${speed.toInt()}x';
    }
    return '${speed.toStringAsFixed(2)}x';
  }

  void _onChanged(double value) {
    setState(() => _currentSpeed = _snap(value));
    widget.controller.playerController.setPlaybackSpeed(_currentSpeed);
  }

  @override
  Widget build(BuildContext context) {
    final localization = VideoMaestroLocalization.of(context);
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final primaryColor = theme.primaryColor;
    final sliderTheme = theme.extension<VideoMaestroTheme>()!.sliderThemeData;

    return Padding(
      padding: EdgeInsets.only(
        top: 20,
        left: 24,
        right: 24,
        bottom: 24 + MediaQuery.paddingOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Drag handle
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 20),
            decoration: BoxDecoration(
              color: colorScheme.onSurface.withAlpha(60),
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Title + current speed badge
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                localization.playbackSpeed,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: primaryColor.withAlpha(30),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _label(_currentSpeed),
                  style: TextStyle(
                    // color: primaryColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // Slider
          SliderTheme(
            data: sliderTheme,
            child: Slider(
              value: _currentSpeed,
              min: _min,
              max: _max,
              divisions: ((_max - _min) / _step).round(),
              onChanged: _onChanged,
            ),
          ),

          // Min / Max labels
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${_min}x',
                  style: TextStyle(
                    color: colorScheme.onSurface.withAlpha(120),
                  ),
                ),
                Text(
                  '${_max.toInt()}x',
                  style: TextStyle(
                    color: colorScheme.onSurface.withAlpha(120),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Done button
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () => Navigator.pop(context),
              child: Text(
                localization.done,
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
