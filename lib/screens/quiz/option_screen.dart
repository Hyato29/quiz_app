import 'dart:async';

import 'package:flutter/material.dart';
import 'package:quiz_app/data/question_option.dart';
import 'package:quiz_app/model/question_option_model.dart';
import 'package:quiz_app/screens/home_screen.dart';
import 'package:quiz_app/screens/quiz/quiz_menu_screen.dart';

class OptionScreen extends StatefulWidget {
  const OptionScreen({super.key});

  @override
  State<OptionScreen> createState() => _OptionScreenState();
}

class _OptionScreenState extends State<OptionScreen>
    with SingleTickerProviderStateMixin {
  int currentQuestionIndex = 0;
  int score = 0;
  bool isAnswered = false;
  int? selectedAnswer;
  int timeLeft = 30;
  Timer? timer;
  late AnimationController _animationController;
  late Animation<double> _animation;
  late List<QuestionOptionModel> questions; // Deklarasi

  // Warna khusus untuk tombol Benar dan Salah
  final Color trueButtonColor = const Color(0xFF4ECDC4); // Hijau Tosca
  final Color falseButtonColor = const Color(0xFFFF6B6B); // Merah

  @override
  void initState() {
    super.initState();
    questions = trueFalseQuestions; // Memuat data pertanyaan Benar/Salah

    _animationController = AnimationController(
      duration: const Duration(seconds: 30),
      vsync: this,
    );
    _animation = Tween<double>(begin: 1, end: 0).animate(_animationController)
      ..addListener(() {
        setState(() {});
      });

    if (questions.isNotEmpty) {
      startTimer();
    }
  }

  void startTimer() {
    if (questions.isEmpty) return;

    timer?.cancel();
    timeLeft = 30;
    _animationController.reset();
    _animationController.forward();
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (timeLeft > 0) {
        setState(() {
          timeLeft--;
        });
      } else {
        timer.cancel();
        if (!isAnswered) {
          checkAnswer(-1); // Waktu habis
        }
      }
    });
  }

  void checkAnswer(int selectedIndex) {
    if (questions.isEmpty) return;

    timer?.cancel();
    _animationController.stop();
    setState(() {
      isAnswered = true;
      selectedAnswer = selectedIndex;
      if (selectedIndex == questions[currentQuestionIndex].correctAnswer) {
        score++;
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      nextQuestion();
    });
  }

  void nextQuestion() {
    if (currentQuestionIndex < questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
        isAnswered = false;
        selectedAnswer = null;
      });
      startTimer();
    } else {
      showResults();
    }
  }

  void showResults() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xFF6C63FF).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.emoji_events,
                  size: 60,
                  color: Color(0xFF6C63FF),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Quiz Selesai",
                style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2C3E50)),
              ),
              const SizedBox(height: 20),
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                decoration: BoxDecoration(
                    color: const Color(0xFF6C63FF).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(15)),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "Skor: $score/${questions.length}",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6C63FF)),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6C63FF),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30))),
                onPressed: () {
                  Navigator.pop(context);
                  setState(() {
                    currentQuestionIndex = 0;
                    score = 0;
                    isAnswered = false;
                    selectedAnswer = null;
                  });
                  startTimer();
                },
                child: const Text(
                  "Main Lagi",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 2, 195, 8),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30))),
                onPressed: () {
                  Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const QuizMenuScreen()));
                },
                child: const Text(
                  "Beranda",
                  style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Color getButtonColor(int index) {
    if (!isAnswered) return Colors.white;

    if (index == questions[currentQuestionIndex].correctAnswer) {
      return Colors.green.shade400; // Jawaban benar
    }

    if (index == selectedAnswer &&
        index != questions[currentQuestionIndex].correctAnswer) {
      return Colors.redAccent; // Jawaban salah yang dipilih
    }

    return Colors.white; // Tombol lain
  }

  @override
  void dispose() {
    timer?.cancel();
    _animationController.dispose();
    super.dispose();
  }

  // Widget untuk membuat tombol jawaban
  Widget _buildAnswerButton({
    required String text,
    required int index,
    required Color baseColor,
  }) {
    Color buttonColor = isAnswered ? getButtonColor(index) : Colors.white;
    IconData? iconData;

    if (isAnswered) {
      if (buttonColor == Colors.green.shade400) {
        iconData = Icons.check_circle;
      } else if (buttonColor == Colors.redAccent) {
        iconData = Icons.cancel;
      }
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: InkWell(
        onTap: isAnswered ? null : () => checkAnswer(index),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: buttonColor,
            borderRadius: BorderRadius.circular(15),
            boxShadow: [
              BoxShadow(
                color: baseColor.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                text,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: buttonColor != Colors.white
                      ? Colors.white
                      : const Color(0xFF2C3E50),
                ),
              ),
              if (iconData != null) ...[
                const SizedBox(width: 15),
                Icon(iconData, color: Colors.white),
              ]
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      // Tampilan jika tidak ada pertanyaan
      return Scaffold(
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [Color(0xFF6C63FF), Color(0xFF3F3D9D)],
            ),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Tidak ada pertanyaan",
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HomeScreen()),
                    );
                  },
                  child: const Text("Kembali ke Beranda"),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF6C63FF), Color(0xFF3F3D9D)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header & Timer
              Container(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.quiz, color: Colors.white, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            "${currentQuestionIndex + 1}/${questions.length}",
                            style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          height: 60,
                          width: 60,
                          child: CircularProgressIndicator(
                            value: _animation.value,
                            backgroundColor: Colors.white24,
                            valueColor: AlwaysStoppedAnimation<Color>(
                                timeLeft > 10
                                    ? Colors.white
                                    : Colors.redAccent),
                            strokeWidth: 5,
                          ),
                        ),
                        Text(
                          timeLeft.toString(),
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              // Question Box
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  physics: const BouncingScrollPhysics(),
                  child: Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(25),
                        decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: [
                              BoxShadow(
                                  color: Colors.black.withOpacity(0.1),
                                  blurRadius: 20,
                                  offset: const Offset(0, 10))
                            ]),
                        child: Column(
                          children: [
                            const Icon(Icons.lightbulb,
                                color: Color(0xFF6C63FF), size: 40),
                            const SizedBox(height: 20),
                            Text(
                              questions[currentQuestionIndex].questionText,
                              style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  height: 1.5,
                                  color: Color(0xFF2C3E50)),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                      // ### BAGIAN YANG DIUBAH: OPSI JAWABAN ###
                      Column(
                        children: [
                          _buildAnswerButton(
                            text: "Benar",
                            index: 0, // 0 untuk Benar
                            baseColor: trueButtonColor,
                          ),
                          _buildAnswerButton(
                            text: "Salah",
                            index: 1, // 1 untuk Salah
                            baseColor: falseButtonColor,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
