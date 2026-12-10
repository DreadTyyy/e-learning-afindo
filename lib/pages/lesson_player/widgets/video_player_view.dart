import 'dart:async';
import 'dart:math' as math;

import 'package:chewie/chewie.dart';
import 'package:elearning_afindo/pages/lesson_player/widgets/error_video_view.dart';
import 'package:elearning_afindo/pages/lesson_player/widgets/placeholder_video_view.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerView extends StatefulWidget {
  final String videoUrl;
  
  const VideoPlayerView({
    super.key,
    required this.videoUrl,
  });

  @override
  State<VideoPlayerView> createState() => _VideoPlayerViewState();
}

class _VideoPlayerViewState extends State<VideoPlayerView> {
  static const _initTimeout = Duration(seconds: 10);

  VideoPlayerController? _videoController;
  ChewieController? _chewieController;
  
  bool _loadFailed = false;
  Duration _resumeAt = Duration.zero;
  Duration _lastPosition = Duration.zero;

  @override
  void initState() {
    super.initState();
    _initPlayer();
  }

  /// Menginisialisasi video controller sesuai dengan url
  /// Menyesuaikan durasi pemutaran awal video
  /// Menginisialisasi chewie controller settings
  Future<void> _initPlayer() async {
    final videoController = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl));
    _videoController = videoController;

    try {
      await videoController.initialize().timeout(_initTimeout);  
      if (!mounted) return;

      if (_resumeAt > Duration.zero) await videoController.seekTo(_resumeAt);
      videoController.addListener(_onVideoChange);

      _chewieController = ChewieController(
        videoPlayerController: videoController,
        allowFullScreen: true,
        allowMuting: false,
        autoPlay: true,
        looping: false,
        materialProgressColors: ChewieProgressColors(
          playedColor: Color(0xFF5D52E8),
          handleColor: Color(0xFF5D52E8),
        ),
        deviceOrientationsAfterFullScreen: [DeviceOrientation.portraitUp],
        errorBuilder: (context, message) => ErrorVideoView(onRetry: _retryVideo, opacity: 0.6)
      );

      setState(() {});
    } catch (e) {
      if (mounted) setState(() => _loadFailed = true);
      debugPrint('Gagal menampilkan video2 $e');
      throw 'Gagal menampilkan video $e';
    }
  }

  /// Mengambil state value video controller
  /// jika posisinya tidak di 0 dtk dan tidak melebihi durasi video maka dijadikan sebagai posisi terakhir
  void _onVideoChange() {
    final value = _videoController?.value;
    if (value == null) return;

    if (value.position > Duration.zero && value.position < value.duration) {
      _lastPosition = value.position;
    }
  }

  /// Mengambil posisi terkini saat retry
  /// jika posisi terkini tidak di 0 dtk maka pakai posisi terkini
  /// jika tidak gunakan posisi terakhir
  void _retryVideo() {
    final currentPost = _videoController?.value.position ?? Duration.zero;
    _resumeAt = currentPost > Duration.zero ? currentPost : _lastPosition;

    debugPrint('RESUME AT: ${_resumeAt.inSeconds}');
    _release();
    setState(() {
      _loadFailed = false;
    });
    _initPlayer();
  }

  /// Menghapus semua controller dan timer ketika sudah tidak digunakan
  void _release() {
    _videoController?.removeListener(_onVideoChange);
    _chewieController?.dispose();
    _videoController?.dispose();
    _chewieController = null;
    _videoController = null;
  }

  @override
  void dispose() {
    _release();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chewieController = _chewieController;
    return Container(
      color: Colors.white,
      child: Stack(
        children: [
          if (chewieController != null)
            Chewie(controller: chewieController)
          else if (_loadFailed)
            ErrorVideoView(onRetry: _retryVideo)
          else
            PlaceholderVideoView(),

          // Back button
          Positioned(
            left: 0,
            top: 0,
            child: Transform.rotate(
              angle: 3 * math.pi / 2,
              child: IconButton(
                constraints: const BoxConstraints.tightFor(width: 40, height: 40),
                onPressed: () => context.pop(),
                icon: Icon(
                  Icons.chevron_left,
                  color: Colors.white,
                  size: 28.0
                )
              ),
            )
          )
        ]
      ),
    );
  }
}
