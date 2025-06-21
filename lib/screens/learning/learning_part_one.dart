import 'package:flutter/material.dart';
import 'package:quiz_app/common/colors.dart';
import 'package:quiz_app/common/learning_text.dart';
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
        controller: ScrollController(),
        scrollDirection: Axis.vertical,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                height: 60,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                    color: Colors.white, borderRadius: BorderRadius.circular(10)),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      backgroundColor: primaryColors.withOpacity(0.2),
                      child: Icon(
                        Icons.flutter_dash,
                        color: primaryColors,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        firstMaterial,
                        softWrap: true,
                        overflow: TextOverflow.visible,
                        style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Colors.brown),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: Colors.white, borderRadius: BorderRadius.circular(10)),
                child: Column(
                  children: [
                    const Text(
                      paragraphOne,
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      paragraphTwo,
                      textAlign: TextAlign.justify,
                    ),
                    const SizedBox(height: 10),
                    Image.asset("assets/images/one.jpg")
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
      )),
    );
  }
}
