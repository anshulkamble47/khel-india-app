import 'package:flutter/material.dart';

class AchievementCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color iconColor;

  const AchievementCard(
    {super.key,
    required this.icon,
    required this.label,
    required this.iconColor,
});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      child: Container(
        width: 110,
        height: 160,
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 40,
              backgroundColor: iconColor.withAlpha(40),
              child: Icon(icon, color: iconColor, size: 42)
            ),
            const SizedBox(height: 10),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Color.fromARGB(255, 108, 106, 106)),
            ),

          ]
        )
      )
    );
  }
}