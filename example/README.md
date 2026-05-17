# Video Maestro 🎬

A highly customizable, feature-rich, and elegant video player package for Flutter, built on top of the official `video_player`. Video Maestro provides a seamless and beautiful user interface out of the box, with smart gestures, dynamic captions, and extensive theming capabilities.

## ✨ Features

- **Out-of-the-box Beautiful UI**: Modern and clean design with animated controls.
- **Smart Gestures**: 
  - Double-tap the sides of the screen to seek forward or backward.
  - Long-press to play at 2x speed dynamically.
- **Robust Captions Support**: Dynamically load subtitles (WebVTT, SRT) from Network, Assets, or Local Files. Includes built-in network caching.
- **Extensive Theming**: Fully customize colors, gradients, icons, and typography using `VideoMaestroTheme`.
- **Flexible Configurations**: Toggle visibility for speed controls, full-screen buttons, and gestures using `OptionsVisibilityControl`.
- **Customizable Overlay**: Easily add custom widgets on top of the video or append extra buttons to the bottom control bar.

## 📦 Installation

Add `video_maestro` to your `pubspec.yaml`:

```yaml
dependencies:
  video_maestro: ^latest_version
```

## 🚀 Usage

### Basic Setup

```dart
import 'package:video_maestro/video_maestro.dart';

// 1. Create a controller
final controller = MaestroController(
  url: 'https://www.example.com/sample.mp4', 
  // url can be a network link, asset path, or local file path!
);

// 2. Initialize it
@override
void initState() {
  super.initState();
  controller.initialize();
}

// 3. Use the VideoMaestro widget
@override
Widget build(BuildContext context) {
  return VideoMaestro(
    controller: controller,
  );
}

// 4. Don't forget to dispose
@override
void dispose() {
  controller.dispose();
  super.dispose();
}
```

### Advanced Configuration & Captions

You can pass a `VideoMaestroConfig` to customize the player behavior and load captions.

```dart
VideoMaestro(
  controller: controller,
  config: VideoMaestroConfig(
    captions: [
      CaptionData(
        name: 'English',
        path: 'assets/captions_en.vtt',
        type: CaptionTypeEnum.vtt,
      ),
      CaptionData(
        name: 'Arabic',
        path: 'https://example.com/captions_ar.srt',
        type: CaptionTypeEnum.srt,
      ),
    ],
    optionsVisibility: const OptionsVisibilityControl(
      doubleTapToSeek: true,
      holdToDoubleSpeed: true,
      showCaptions: true,
      showSpeedButton: true,
    ),
    doubleTapSeekTime: 10, // Seek 10 seconds
    extraBottomButtons: [
      IconButton(
        icon: const Icon(Icons.share, color: Colors.white),
        onPressed: () => print('Share tapped!'),
      ),
    ],
  ),
)
```

### Full-Screen Mode

Video Maestro handles full-screen routing gracefully. You can provide a specific configuration for when the user enters full-screen mode:

```dart
VideoMaestro(
  controller: controller,
  fullScreenConfig: const VideoMaestroConfig(
    // Specific config when in full-screen
  ),
)
```
*(You can also use `VideoMaestro.fullScreen` directly if you are managing the route yourself).*

### Theming

Wrap your app or screen with a customized `VideoMaestroTheme` using `VideoMaestroThemeOverrider`, or define it in your `MaterialApp`'s `extensions`.

```dart
VideoMaestroThemeOverrider(
  theme: const VideoMaestroTheme(
    backgroundColor: Colors.black,
    iconColor: Colors.blueAccent,
    seekOverlayIconColor: Colors.blueAccent,
    seekBarTrackColor: Colors.grey,
    seekBarBufferColor: Colors.white54,
  ),
  child: VideoMaestro(controller: controller),
)
```
