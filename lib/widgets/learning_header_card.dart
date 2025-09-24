// File: widgets/learning_header_card.dart

import 'package:flutter/material.dart';
import 'package:quiz_app/common/colors.dart'; // Sesuaikan path jika perlu

class LearningHeaderCard extends StatelessWidget {
  final String title;

  const LearningHeaderCard({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 60,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
      ),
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
          Expanded(
            child: Text(
              title,
              softWrap: true,
              overflow: TextOverflow.visible,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.brown,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
