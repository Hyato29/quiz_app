import 'package:flutter/material.dart';
import 'package:quiz_app/common/colors.dart';
import 'package:quiz_app/common/learning_text.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

class LearningPartFour extends StatefulWidget {
  const LearningPartFour({super.key});

  @override
  State<LearningPartFour> createState() => _LearningPartFourState();
}

class _LearningPartFourState extends State<LearningPartFour> {
  late YoutubePlayerController _controller;

  @override
  void initState() {
    super.initState();
    const videoURL = 'https://youtu.be/yoFP3-N8TM4?feature=shared';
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
    return Scaffold(
        body: SafeArea(
      child: SingleChildScrollView(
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
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)),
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
                        fourthMaterial,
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
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10)),
                child: const Text(
                  paragraphFourFirst,
                  textAlign: TextAlign.justify,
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
              ),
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
                    Center(child: Image.asset("assets/images/eleven.jpg")),
                    const SizedBox(height: 10),
                    const Text(
                      "Video Pembelajaran Ruang Guru",
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      "https://app.ruangguru.com/ruangbelajar/v/video-1-pentingnya-menjaga-asupan-makanan-sehat-ca4qv9gych-hr-sd-kelas-5-tematik",
                      style: TextStyle(
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    ));
  }
}
