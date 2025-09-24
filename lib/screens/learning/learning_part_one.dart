// File: learning_part_one.dart

import 'package:flutter/material.dart';
import 'package:quiz_app/common/learning_text.dart';
import 'package:quiz_app/widgets/learning_header_card.dart'; // Impor widget header baru
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class LearningPartOne extends StatefulWidget {
  const LearningPartOne({super.key});

  @override
  State<LearningPartOne> createState() => _LearningPartOneState();
}

class _LearningPartOneState extends State<LearningPartOne> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    const videoURL = 'https://youtu.be/NN67gT8pURg?si=usv_gKlb4Y_I4Tt-';
    _controller = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId(videoURL)!,
      flags: const YoutubePlayerFlags(
        autoPlay: false,
        mute: false,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // REFACTOR: Gunakan widget header yang sudah dibuat
                const LearningHeaderCard(title: firstMaterial),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10)),
                  child: const Column(
                    children: [
                      Text(
                        paragraphOne,
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: YoutubePlayer(
                      controller: _controller,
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
