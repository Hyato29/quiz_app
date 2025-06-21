import 'package:flutter/material.dart';
import 'package:quiz_app/common/learning_text.dart';
import 'package:quiz_app/screens/learning/learning_part_five.dart';
import 'package:quiz_app/screens/learning/learning_part_four.dart';
import 'package:quiz_app/screens/learning/learning_part_one.dart';
import 'package:quiz_app/screens/learning/learning_part_three.dart';
import 'package:quiz_app/screens/learning/learning_part_two.dart';
import 'package:quiz_app/screens/quiz/remidi_screen.dart';

class LearningScreen extends StatefulWidget {
  const LearningScreen({super.key});

  @override
  State<LearningScreen> createState() => _LearningScreenState();
}

class _LearningScreenState extends State<LearningScreen> {
  Widget _buildCategoryCard(BuildContext context, String title, IconData icon,
      Color color, VoidCallback ontTap) {
    return GestureDetector(
      onTap: ontTap,
      child: Container(
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              )
            ]),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 50,
              height: 50,
              margin: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                  color: color.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8)),
              child: Icon(
                icon,
                color: color,
              ),
            ),
            Expanded(
              child: Text(
                title,
                softWrap: true,
                overflow: TextOverflow.visible,
                style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown),
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF6C63FF), Color(0xFF3F3D9D)])),
        child: SafeArea(
            child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              const Text(
                "Materi Pembelajaran",
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              const Text(
                "Ilmu Pengetahuan Alam dan Sosial",
                style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              const SizedBox(height: 20),
              Text(
                "Pilih kategori pembelajaran untuk mulai belajar",
                style: TextStyle(
                    fontSize: 16, color: Colors.white.withOpacity(0.8)),
              ),
              const SizedBox(height: 40),
              Expanded(
                  child: GridView.count(
                crossAxisCount: 1,
                childAspectRatio: 4,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                children: [
                  _buildCategoryCard(
                    context,
                    firstMaterial,
                    Icons.flutter_dash,
                    const Color(0xFFFF6B6B),
                    () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                        return const LearningPartOne();
                      }));
                    },
                  ),
                  _buildCategoryCard(
                    context,
                    secondMaterial,
                    Icons.flutter_dash,
                    const Color(0xFF4ECDC4),
                    () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                        return const LearningPartTwo();
                      }));
                    },
                  ),
                  _buildCategoryCard(
                    context,
                    thirdMaterial,
                    Icons.flutter_dash,
                    const Color(0xFFFFBE0B),
                    () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                        return const LearningPartThree();
                      }));
                    },
                  ),
                  _buildCategoryCard(
                    context,
                    fourthMaterial,
                    Icons.flutter_dash,
                    const Color(0xFF95E1D3),
                    () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                        return const LearningPartFour();
                      }));
                    },
                  ),
                  _buildCategoryCard(
                    context,
                    fifthMaterial,
                    Icons.flutter_dash,
                    const Color.fromARGB(255, 9, 236, 195),
                    () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                        return const LearningPartFive();
                      }));
                    },
                  ),
                  _buildCategoryCard(
                    context,
                    "Remidi",
                    Icons.task,
                    const Color.fromARGB(255, 9, 236, 195),
                    () {
                      Navigator.push(context,
                          MaterialPageRoute(builder: (context) {
                        return const RemidiScreen();
                      }));
                    },
                  ),
                ],
              ))
            ],
          ),
        )),
      ),
    );
  }
}
