import 'package:flutter/material.dart';
import 'package:khel_india/Screens/fitness_tests.dart';
import 'package:khel_india/Screens/leaderboards_screen.dart';
import 'package:khel_india/Screens/profile_screen.dart';
import 'package:khel_india/utils/colors.dart';
import 'package:khel_india/widgets/achievement_card.dart';
import 'package:khel_india/widgets/progress_card.dart';

void main() {
  runApp(const KhelIndia());
}

class KhelIndia extends StatefulWidget {
  const KhelIndia({super.key});

  @override
  State<KhelIndia> createState() => _KhelIndiaState();
}

class _KhelIndiaState extends State<KhelIndia> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomePage(),
    const LeaderboardsScreen(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Khel India',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          elevation: 1,
          titleTextStyle: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 25,
          ),
          iconTheme: IconThemeData(color: Colors.black),
        ),
      ),
      home: Scaffold(
        body: _pages[_currentIndex],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(
                icon: Icon(Icons.emoji_events), label: 'Leaderboards'),
            BottomNavigationBarItem(
                icon: Icon(Icons.person_outline), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}

// ==================== HOME PAGE ====================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Padding(
          padding: EdgeInsets.only(left: 12.0),
          child: Text('Khel India'),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: Image.asset(
              "assets/icons/app_logo.png",
              height: 50,
              width: 50,
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1.0),
          child: Container(color: Colors.grey, height: 1.0),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 32),
            Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 20),
              child: const Text(
                'Hello, Alex!',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 33),
              ),
            ),
            const SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const FitnessTests(),
                    ),
                  );
                },
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(50),
                  right: Radius.circular(50),
                ),
                child: Card(
                  color: greenThemeColor,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.horizontal(
                      left: Radius.circular(50),
                      right: Radius.circular(50),
                    ),
                  ),
                  elevation: 4,
                  child: Container(
                    alignment: Alignment.center,
                    height: 80,
                    width: double.infinity,
                    child: const Text(
                      'START NEW TEST',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 26),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 20),
              child: const Text(
                "YOUR PROGRESS",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: const [
                    ProgressCard(
                      title: 'Vertical Jump',
                      data: '28',
                      unit: 'inches',
                      progress: 0.7,
                    ),
                    SizedBox(width: 16),
                    ProgressCard(
                      title: 'Push Ups',
                      data: '45',
                      unit: 'reps',
                      progress: 0.45,
                    ),
                    SizedBox(width: 16),
                    ProgressCard(
                      title: 'Sprint',
                      data: '12.3',
                      unit: 'sec',
                      progress: 0.6,
                    ),
                    SizedBox(width: 16),
                    ProgressCard(
                      title: 'Sit Ups',
                      data: '30',
                      unit: 'reps',
                      progress: 0.5,
                    ),
                    SizedBox(width: 16),
                    ProgressCard(
                      title: 'Plank',
                      data: '2',
                      unit: 'min',
                      progress: 0.8,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 40),
            Container(
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 20),
              child: const Text(
                "ACHIEVEMENT BADGES",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                spacing: 10.0,
                children: const [
                  AchievementCard(
                    icon: Icons.emoji_events,
                    label: 'First Test Completed',
                    iconColor: Colors.amber,
                  ),
                  AchievementCard(
                    icon: Icons.person_outline_rounded,
                    label: 'Personal Best Achieved',
                    iconColor: Colors.amber,
                  ),
                  AchievementCard(
                    icon: Icons.shield_outlined,
                    label: 'National Ranking',
                    iconColor: Colors.amber,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 45),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                decoration: BoxDecoration(
                  color: Colors.green[300],
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: Colors.grey.shade300, width: 1),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    Text(
                      'STATUS',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Icon(
                      Icons.access_time,
                      size: 26,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
