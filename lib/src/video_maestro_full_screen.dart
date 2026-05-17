part of video_maestro;

class VideoMaestroFullScreen extends StatefulWidget {
  final MaestroController controller;
  final VideoMaestroConfig config;
  const VideoMaestroFullScreen({super.key, required this.controller, required this.config,});

  static const String routeName = '/videoMaestroFullScreen';

  @override
  State<VideoMaestroFullScreen> createState() => _VideoMaestroFullScreenState();
}

class _VideoMaestroFullScreenState extends State<VideoMaestroFullScreen> {
  bool _isScreenWakeWasEnabled = true;

  @override
  initState() {
    super.initState();
    widget.controller.isInFullScreenNotifier.value = true;

    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);

    enableScreenWake();
  }

  @override
  void dispose() {
    disableScreenWake();
    super.dispose();
  }

  void enableScreenWake() async {
    try{
      _isScreenWakeWasEnabled = await WakelockPlus.enabled;

      if(!_isScreenWakeWasEnabled){
        WakelockPlus.enable();
      }
    } catch(e){}
  }

  void disableScreenWake(){
    if(!_isScreenWakeWasEnabled){
      WakelockPlus.disable();
    }
  }

  @override
  Widget build(BuildContext context) {
    final VideoMaestroTheme config = Theme.of(context).extension<VideoMaestroTheme>()!;

    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, result) {
        if(didPop){
          SystemChrome.setEnabledSystemUIMode(
            SystemUiMode.manual,
            overlays: SystemUiOverlay.values,
          );

          SystemChrome.setPreferredOrientations(config.appPreferredOrientations);

          widget.controller.isInFullScreenNotifier.value = false;
        }
      },
      child: Scaffold(
        backgroundColor: config.backgroundColor,
        body: SafeArea(
          bottom: false,
          child: Center(
            child: VideoMaestro.fullScreen(
              controller: widget.controller,
              config: widget.config,
            ),
          ),
        ),
      ),
    );
  }
}
