part of video_maestro;

extension VideoMaestroStringEx on String{
  bool get isAsset => startsWith('assets/');
  bool get isNetwork => trim().toLowerCase().startsWith(RegExp(r'https?|rtsp://|rtmp://'));
}