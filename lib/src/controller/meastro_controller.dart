part of video_maestro;

class MaestroController{
  final String url;
  late final CaptionLoaderHelper captionLoaderHelper;
  MaestroController({
    required this.url,
    VideoPlayerController? videoPlayerController,
  }){
    if(videoPlayerController != null){
      playerController = videoPlayerController;
    } else {
      // Initialize based on url source
      if(url.isAsset){
        playerController = VideoPlayerController.asset(url);
      } else if(url.isNetwork){
        playerController = VideoPlayerController.networkUrl(Uri.parse(url));
      } else {
        playerController = VideoPlayerController.file(File(url));
      }
    }

    captionLoaderHelper = CaptionLoaderHelper(
      controller: this
    );
  }

  late final VideoPlayerController playerController;

  int seekingToUnBufferedArea = 0;

  // State notifier
  final BehaviorSubject<VideoMaestroState> playerStateNotifier = BehaviorSubject.seeded(VideoMaestroInitialState());
  VideoMaestroState get creationState => playerStateNotifier.value;
  void setState(VideoMaestroState state) => playerStateNotifier.value = state;

  BehaviorSubject<bool> isInFullScreenNotifier = BehaviorSubject.seeded(false);

  Future<void> initialize() async{
    setState(VideoMaestroLoadingState());

   // if(!playerController.value.isInitialized){
      try{
        await playerController.initialize();
        setState(VideoMaestroSuccessState());
      } catch(e){
        setState(VideoMaestroFailureState());
        log("Error initializing video controller: ${e.toString()}");
      }
   // }
  }


  void pause() {
    playerController.pause();
  }

  void play() {
    playerController.play();
  }

  Future<void> seekTo(Duration position) async {
    if(_isSeekingInBufferedArea(position)){
      await playerController.seekTo(position);
    } else {
      seekingToUnBufferedArea++;
      await playerController.seekTo(position).whenComplete(() {
        seekingToUnBufferedArea--;
      },);
    }
  }

  bool _isSeekingInBufferedArea(Duration position) {
    final buffered = playerController.value.buffered;

    for (final range in buffered) {
      if (position >= range.start && position <= range.end) {
        return false;
      }
    }

    return true;
  }

  bool get isPlaying => playerController.value.isPlaying;

  Future<void> dispose() async {
    await playerController.dispose();
    playerStateNotifier.close();
    captionLoaderHelper.dispose();
  }
}