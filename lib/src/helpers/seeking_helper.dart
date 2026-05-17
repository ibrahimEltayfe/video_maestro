part of video_maestro;

class SeekingHelper {
  final MaestroController maestroController;
  final int seekTime;
  SeekingHelper({required this.maestroController, int? seekTime}) : seekTime = seekTime ?? 5;

  final ValueNotifier<SeekingType?> seekingTypeNotifier = ValueNotifier(null);
  Timer? _debouncer;

  void _startSeekingDebounce(SeekingType type){
    _stopSeekingDebounce();

    seekingTypeNotifier.value = type;

    _debouncer = Timer(const Duration(seconds: 1), () {
      seekingTypeNotifier.value = null;
    });
  }

  void _stopSeekingDebounce(){
    _debouncer?.cancel();
    _debouncer = null;
  }

  void onDoubleTapDown(SeekingType value) {
    if(value == SeekingType.forward){
      maestroController.seekTo(Duration(seconds: maestroController.playerController.value.position.inSeconds + seekTime));
      _startSeekingDebounce(SeekingType.forward);
    } else {
      maestroController.seekTo(Duration(seconds: maestroController.playerController.value.position.inSeconds - seekTime));
      _startSeekingDebounce(SeekingType.backward);
    }
  }

  void dispose(){
    seekingTypeNotifier.dispose();
    _debouncer?.cancel();
    _debouncer = null;
  }
}