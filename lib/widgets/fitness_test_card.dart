import 'package:flutter/material.dart';
import 'package:khel_india/Screens/test_instructions.dart';
import 'package:khel_india/Screens/test_instructions.dart';
import 'package:khel_india/models/fitness_test_info.dart';

class FitnessTestCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String testName;
  final String lastScore;
  final bool isCompleted;
  final FitnessTestInfo testInfo; // 👈 add this to pass data

  const FitnessTestCard({
    super.key,
    required this.icon,
    required this.iconColor,
    required this.testName,
    required this.lastScore,
    required this.testInfo,
    this.isCompleted = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => TestInstructions(testInfo: testInfo), // 👈 pass testInfo
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: Colors.grey.shade400,
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor: iconColor.withOpacity(0.2),
              child: Icon(
                icon,
                color: iconColor,
                size: 28,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    testName,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    lastScore,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),
            CircleAvatar(
              radius: 16,
              backgroundColor: isCompleted ? Colors.green.shade100 : Colors.grey.shade200,
              child: Icon(
                isCompleted ? Icons.check : Icons.close,
                color: isCompleted ? Colors.green : Colors.grey,
                size: 18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
