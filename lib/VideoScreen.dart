import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class Videoscreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return _VideoscreenState();
  }
}

class _VideoscreenState extends State<Videoscreen> {
  late VideoPlayerController _videoPlayerController;
  bool _isPlaying = false;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    super.initState();
    _videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(
        "https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4"));

    _initializeVideoPlayerFuture =
        _videoPlayerController.initialize().then((_) {
      setState(() {});
    });

    _videoPlayerController.addListener(() {
      setState(() {
        _isPlaying = _videoPlayerController.value.isPlaying;
      });
    });
  }

  void _togglePlayPause() {
    if (_videoPlayerController.value.isPlaying) {
      _videoPlayerController.pause();
    } else {
      _videoPlayerController.play();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      FutureBuilder(
          future: _initializeVideoPlayerFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.done) {
              return Container(
                color: Colors.grey,
                child: AspectRatio(
                    aspectRatio: _videoPlayerController.value.aspectRatio,
                    child: VideoPlayer(_videoPlayerController)),
              );
            } else if (snapshot.hasError) {
              return const Text("Error in downloading the video");
            } else {
              return const CircularProgressIndicator();
            }
          }),
      FloatingActionButton(
        onPressed: () {
          _togglePlayPause();
        },
        child: Icon(_isPlaying ? Icons.pause : Icons.play_arrow),
      )
    ]);
  }
}
