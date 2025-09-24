// File: learning_detail.dart

import 'package:flutter/material.dart';
import 'package:quiz_app/widgets/learning_header_card.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';
import '../common/learning_text.dart';

class LearningDetail extends StatefulWidget {
  final String title;
  final String content;
  final String videoUrl;

  const LearningDetail({
    super.key,
    required this.title,
    required this.content,
    required this.videoUrl,
  });

  @override
  State<LearningDetail> createState() => _LearningDetailState();
}

class _LearningDetailState extends State<LearningDetail> {
  // FIX 1: Jadikan controller nullable
  YoutubePlayerController? _controller;

  @override
  void initState() {
    super.initState();
    // FIX 1: Hanya inisialisasi controller jika URL tidak kosong
    if (widget.videoUrl.isNotEmpty) {
      final videoId = YoutubePlayer.convertUrlToId(widget.videoUrl);
      if (videoId != null) {
        _controller = YoutubePlayerController(
          initialVideoId: videoId,
          flags: const YoutubePlayerFlags(
            autoPlay: false,
            mute: false,
          ),
        );
      }
    }
  }

  @override
  void dispose() {
    // FIX 1: Dispose controller hanya jika ada
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        // FIX 2: Bungkus dengan SingleChildScrollView agar bisa di-scroll
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // REFACTOR: Gunakan widget header yang sudah dibuat
                const LearningHeaderCard(title: secondMaterial),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        widget.content,
                        style: const TextStyle(fontSize: 16),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),

                // FIX 1: Tampilkan YoutubePlayer hanya jika controller ada (URL valid)
                if (_controller != null)
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: YoutubePlayer(
                        controller: _controller!,
                        showVideoProgressIndicator: true,
                      ),
                    ),
                  )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
