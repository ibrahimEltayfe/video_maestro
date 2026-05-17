part of video_maestro;

class MaestroDoubleSpeedView extends StatefulWidget {
  const MaestroDoubleSpeedView({super.key});

  @override
  State<MaestroDoubleSpeedView> createState() => _MaestroDoubleSpeedViewState();
}

class _MaestroDoubleSpeedViewState extends State<MaestroDoubleSpeedView> with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final direction = Directionality.of(context);

    return Align(
      alignment: Alignment.topCenter,
      child: FadeTransition(
        opacity: _controller.drive(Tween(begin: 0.6, end: 1.0)),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.white10,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 2,
            children: [
              const Text(
                "2x",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
              Icon(
                direction == TextDirection.ltr
                    ? Icons.fast_forward_rounded
                    : Icons.fast_rewind_rounded,
                size: 20,
                color: Colors.white70,
              )
            ],
          ),
        ),
      ),
    );
  }
}
