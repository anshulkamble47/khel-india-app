import 'package:flutter/material.dart';
import 'package:khel_india/models/fitness_test_info.dart';
import 'package:khel_india/widgets/fitness_test_card.dart';

class FitnessTests extends StatelessWidget {
  const FitnessTests({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Fitness Test"),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 1,
      ),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: ListView(
                children: [
                  FitnessTestCard(
                    icon: Icons.crop_16_9,
                    iconColor: const Color(0xFF4CAF50),
                    testName: "Sit and Reach",
                    lastScore: "Last Score: 20 cm",
                    testInfo: fitnessTests[0],
                    isCompleted: true,
                  ),
                  FitnessTestCard(
                    icon: Icons.arrow_upward,
                    iconColor: Colors.blue,
                    testName: "Vertical Jump",
                    lastScore: "Last Score: 28 inches",
                    testInfo: fitnessTests[1],
                    isCompleted: true,
                  ),
                  FitnessTestCard(
                    icon: Icons.radio_button_checked, // target
                    iconColor: Color(0xFF4CAF50),
                    testName: "Broad Jump",
                    lastScore: "Last Score: 2.1 meters",
                    testInfo: fitnessTests[2],
                    isCompleted: false,
                  ),
                  FitnessTestCard(
                    icon: Icons.fitness_center,
                    iconColor: Colors.blue,
                    testName: "Medicine Ball Throw",
                    lastScore: "Last Score: 5.5 meters",
                    testInfo: fitnessTests[3],
                    isCompleted: true,
                  ),
                  FitnessTestCard(
                    icon: Icons.directions_run,
                    iconColor: Color(0xFF4CAF50),
                    testName: "Standing Start",
                    lastScore: "Last Score: 40m in 5.2s",
                    testInfo: fitnessTests[4],
                    isCompleted: false,
                  ),
                  FitnessTestCard(
                    icon: Icons.sports_gymnastics,
                    iconColor: Colors.blue,
                    testName: "Shuttle Run",
                    lastScore: "Last Score: 52 seconds",
                    testInfo: fitnessTests[5],
                    isCompleted: true,
                  ),
                  FitnessTestCard(
                    icon: Icons.fitness_center,
                    iconColor: Color(0xFF4CAF50),
                    testName: "Sit-Ups",
                    lastScore: "Last Score: 45 reps",
                    testInfo: fitnessTests[6],
                    isCompleted: true,
                  ),
                  FitnessTestCard(
                    icon: Icons.watch,
                    iconColor: Colors.blue,
                    testName: "Endurance Run",
                    lastScore: "Last Score: 5KM in 25:30",
                    testInfo: fitnessTests[7],
                    isCompleted: false,
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 100, vertical: 12),
            child: SafeArea(
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    // Apply button action
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    "Apply",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      // bottomNavigationBar: BottomNavigationBar(
      //   items: const [
      //     BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.emoji_events),
      //       label: 'Leaderboards',
      //     ),
      //     BottomNavigationBarItem(
      //       icon: Icon(Icons.person_outline),
      //       label: 'Profile',
      //     ),
      //   ],
      // ),
    );
  }
}
