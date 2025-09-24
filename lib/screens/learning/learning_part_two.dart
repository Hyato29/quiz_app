// File: learning_part_two.dart

import 'package:flutter/material.dart';
import 'package:quiz_app/common/learning_text.dart';
import 'package:quiz_app/widgets/learning_detail.dart';
import 'package:quiz_app/widgets/learning_header_card.dart'; // Impor widget header baru

class LearningPartTwo extends StatefulWidget {
  const LearningPartTwo({super.key});

  @override
  State<LearningPartTwo> createState() => _LearningPartTwoState();
}

class _LearningPartTwoState extends State<LearningPartTwo> {
  Widget _buildCategoryCard(BuildContext context, String title, String image,
      Color color, VoidCallback ontTap) {
    return GestureDetector(
      onTap: ontTap,
      child: Container(
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 10,
                offset: const Offset(0, 5),
              )
            ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              image,
              height: 80,
            ),
            const SizedBox(height: 15),
            Text(
              title,
              style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2C3E50)),
            ),
            const SizedBox(height: 5),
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
                // REFACTOR: Gunakan widget header yang sudah dibuat
                const LearningHeaderCard(title: secondMaterial),
                const SizedBox(height: 20),
                Text(
                  "Pilih Bagian dan Fungsi Sistem Pencernaan Manusia untuk Detailnya",
                  style: TextStyle(
                      fontSize: 16, color: Colors.white.withOpacity(0.8)),
                ),
                const SizedBox(height: 20),
                Expanded(
                    child: GridView.count(
                  crossAxisCount: 2,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  children: [
                    _buildCategoryCard(
                      context,
                      "Mulut",
                      "assets/images/two.jpg",
                      const Color(0xFFFF6B6B),
                      () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return const LearningDetail(
                            title: "Mulut",
                            content: mulutText,
                            videoUrl:
                                "https://youtu.be/OMAQQmkjQrY?si=fQ9qvcg6nesszRU9",
                          );
                        }));
                      },
                    ),
                    _buildCategoryCard(
                      context,
                      "Kerongkongan",
                      "assets/images/three.jpg",
                      const Color(0xFFFF6B6B),
                      () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return const LearningDetail(
                            title: "Kerongkongan",
                            content: kerongkonganText,
                            videoUrl:
                                "https://youtu.be/DadlqO60qrk?si=V54LrXBTvnh3toVu",
                          );
                        }));
                      },
                    ),
                    _buildCategoryCard(
                      context,
                      "Lambung",
                      "assets/images/four.jpg",
                      const Color(0xFFFF6B6B),
                      () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return const LearningDetail(
                            title: "Lambung",
                            content: lambungText,
                            videoUrl:
                                "https://youtu.be/cDjqfaDLkkI?si=FD55nztVvInCVEVN",
                          );
                        }));
                      },
                    ),
                    _buildCategoryCard(
                      context,
                      "Usus Halus",
                      "assets/images/five.jpg",
                      const Color(0xFFFF6B6B),
                      () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return const LearningDetail(
                            title: "Usus Halus",
                            content: ususHalusText,
                            videoUrl:
                                "https://youtu.be/Fnk9cBUXJhw?si=NXpV5SRI7ru6uT--",
                          );
                        }));
                      },
                    ),
                    _buildCategoryCard(
                      context,
                      "Pangkreas",
                      "assets/images/six.jpg",
                      const Color(0xFFFF6B6B),
                      () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return const LearningDetail(
                            title: "Pangkreas",
                            content: pangkreasText,
                            videoUrl: "",
                          );
                        }));
                      },
                    ),
                    _buildCategoryCard(
                      context,
                      "Hati",
                      "assets/images/seven.jpg",
                      const Color(0xFFFF6B6B),
                      () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return const LearningDetail(
                            title: "Hati",
                            content: hatiText,
                            videoUrl: "",
                          );
                        }));
                      },
                    ),
                    _buildCategoryCard(
                      context,
                      "Kantong Empedu",
                      "assets/images/eight.jpg",
                      const Color(0xFFFF6B6B),
                      () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return const LearningDetail(
                            title: "Kantong Empedu",
                            content: kantongEmpeduText,
                            videoUrl: "",
                          );
                        }));
                      },
                    ),
                    _buildCategoryCard(
                      context,
                      "Usus Besar",
                      "assets/images/nine.jpg",
                      const Color(0xFFFF6B6B),
                      () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return const LearningDetail(
                            title: "Usus Besar",
                            content: ususBesarText,
                            videoUrl:
                                "https://youtu.be/Edau_Dt8sZ8?si=B9CF6n_VRUFQ28hs",
                          );
                        }));
                      },
                    ),
                    _buildCategoryCard(
                      context,
                      "Rektum & Anus",
                      "assets/images/ten.jpg",
                      const Color(0xFFFF6B6B),
                      () {
                        Navigator.push(context,
                            MaterialPageRoute(builder: (context) {
                          return const LearningDetail(
                            title: "Rektum & Anus",
                            content: rektumAnusText,
                            videoUrl:
                                "https://youtu.be/d61uxp8PjxU?si=2WfmqwGgG4BZRQq0",
                          );
                        }));
                      },
                    ),
                  ],
                ))
              ],
            ),
          ),
        ),
      ),
    );
  }
}
