import 'package:flutter/material.dart';
import 'package:quiz_app/common/colors.dart';
import 'package:quiz_app/common/learning_text.dart';
import 'package:quiz_app/widgets/learning_detail.dart';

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
      body: SafeArea(
        child: Container(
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
                          secondMaterial,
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
                          );
                        }));
                      },
                    ),
                  ],
                ))
              ],
            ),
          )),
        ),
      ),
    );
  }
}
