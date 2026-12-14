import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';
import '../models/movie.dart';

class PlayerScreen extends StatefulWidget {
  final Movie movie;
  const PlayerScreen({super.key, required this.movie});
  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  late final VideoPlayerController _c;

  @override
  void initState() {
    super.initState();
    _c = VideoPlayerController.networkUrl(Uri.parse(widget.movie.videoUrl));
    _c.addListener(() {
      if (mounted) setState(() {});
    });
    _c.initialize().then((_) {
      if (mounted) {
        setState(() {});
        _c.play();
      }
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _seek(int seconds) async {
    final p = (await _c.position) ?? Duration.zero;
    await _c.seekTo(p + Duration(seconds: seconds));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(title: Text(widget.movie.title)),
      body: Center(
        child: _c.value.hasError
            ? const Text('Video gagal dimuat')
            : !_c.value.isInitialized
                ? const CircularProgressIndicator()
                : Column(mainAxisSize: MainAxisSize.min, children: [
                    AspectRatio(
                        aspectRatio: _c.value.aspectRatio,
                        child: VideoPlayer(_c)),
                    VideoProgressIndicator(_c, allowScrubbing: true),
                    Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                      IconButton(
                          iconSize: 40,
                          tooltip: '-10s',
                          icon: const Icon(Icons.replay_10),
                          onPressed: () => _seek(-10)),
                      IconButton(
                        iconSize: 56,
                        tooltip: 'Play/Pause',
                        icon: Icon(_c.value.isPlaying
                            ? Icons.pause_circle
                            : Icons.play_circle),
                        onPressed: () =>
                            _c.value.isPlaying ? _c.pause() : _c.play(),
                      ),
                      IconButton(
                          iconSize: 40,
                          tooltip: '+10s',
                          icon: const Icon(Icons.forward_10),
                          onPressed: () => _seek(10)),
                    ]),
                  ]),
      ),
    );
  }
}
