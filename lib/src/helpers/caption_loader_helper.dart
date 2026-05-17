part of video_maestro;

//todo: refactor and add state for every caption
class CaptionLoaderHelper {
  final MaestroController controller;
  CaptionLoaderHelper({required this.controller});

  final Map<String, ClosedCaptionFile> _loadedCaptions = {};
  final Map<String, Future<ClosedCaptionFile>> _inflightDownloads = {};

  final BehaviorSubject<CaptionData?> activeCaptionNotifier = BehaviorSubject<CaptionData?>.seeded(null);
  bool isActive(String path) => activeCaptionNotifier.value?.path == path;

  String? get _activePath => activeCaptionNotifier.value?.path;

  Future<void> loadAndApply(CaptionData caption) async {
    //if it is already the current caption and it is already loaded, do nothing
    if (_activePath == caption.path && _loadedCaptions.containsKey(caption.path)) {
      return;
    }

    final file = await _resolve(caption);
    await _applyCaption(file);
    activeCaptionNotifier.value = caption;
  }

  Future<void> clearCaption() async {
    await controller.playerController.setClosedCaptionFile(null);
    activeCaptionNotifier.value = null;
  }

  Future<ClosedCaptionFile> _resolve(CaptionData captionData) async {
    // if already loaded, then return it
    if (_loadedCaptions.containsKey(captionData.path)) {
      return _loadedCaptions[captionData.path]!;
    }

    // if it is from network, then download first and then return it
    if (captionData.path.isNetwork) {
      if (_inflightDownloads.containsKey(captionData.path)) {
        // Another call is already downloading, wait for it
        return _inflightDownloads[captionData.path]!;
      }

      // Start download and register it as in-flight.
      final future = _downloadAndCacheCaption(captionData);
      _inflightDownloads[captionData.path] = future;

      try {
        return await future;
      } finally {
        _inflightDownloads.remove(captionData.path);
      }
    } else {
      // 3. Asset or local file — straightforward, no deduplication needed.
      final file = await _loadAssetOrFile(captionData);
      _loadedCaptions[captionData.path] = file;
      return file;
    }
  }

  /// Downloads a network caption, saves it to a temp file in disk,
  Future<ClosedCaptionFile> _downloadAndCacheCaption(CaptionData captionData) async {
    File? diskFile;

    try {
      final tempDir = await getTemporaryDirectory();
      diskFile = File('${tempDir.path}/video_maestro_captions/${DateTime.now().millisecondsSinceEpoch.toString()}');
    } catch (_) {
      diskFile = null;
    }

    // Download the file
    final response = await http.get(Uri.parse(captionData.path));

    if (response.statusCode != 200) {
      throw Exception(
        'Failed to download caption: ${response.statusCode} => ${captionData.path}',
      );
    }

    final content = response.body;

    if (diskFile != null) {
      try {
        await diskFile.parent.create(recursive: true);
        await diskFile.writeAsString(content);
      } catch (e) {
        log("Error saving caption file: ${e.toString()}");
      }
    }

    final file = _parse(content, captionData);
    _loadedCaptions[captionData.path] = file;
    return file;
  }

  /// Loads caption content from an asset or local file path.
  Future<ClosedCaptionFile> _loadAssetOrFile(CaptionData captionData) async {
    final String content;
    if (captionData.path.isAsset) {
      content = await rootBundle.loadString(captionData.path);
    } else {
      content = await File(captionData.path).readAsString();
    }
    return _parse(content,captionData);
  }

  Future<void> _applyCaption(ClosedCaptionFile file) async {
    await controller.playerController.setClosedCaptionFile(
      Future.value(file),
    );
  }

  /// Parses raw caption content into a [ClosedCaptionFile].
  ClosedCaptionFile _parse(String content, CaptionData captionData) {
    switch (captionData.type) {
      case CaptionTypeEnum.vtt:
        return WebVTTCaptionFile(content);
      case CaptionTypeEnum.srt:
        return SubRipCaptionFile(content);
      default:
        return captionData.path.endsWith('.vtt')
            ? WebVTTCaptionFile(content)
            : SubRipCaptionFile(content);
    }
  }

  void dispose(){
    activeCaptionNotifier.close();
  }
}
