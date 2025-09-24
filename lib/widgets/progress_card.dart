import 'package:flutter/material.dart';

class ProgressCard extends StatelessWidget {
  final String title;
  final String data;
  final double progress; 
  final String unit;

  const ProgressCard({
    super.key,
    required this.title,
    required this.data,
    required this.progress ,
    required this.unit ,
    });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadiusGeometry.circular(20),
        side: const BorderSide(
          color: Colors.grey,
          width: 2,
        )
      ),
      elevation: 0,
      child: Container(
        width: 175,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 50,
                  height: 50,
                  child: CircularProgressIndicator(
                    value: progress,
                    strokeWidth: 8,
                    backgroundColor: Colors.grey[300],
                    valueColor: AlwaysStoppedAnimation<Color>(const Color.fromARGB(255, 114, 244, 44)),
                  ),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      data,
                      style: const TextStyle(

                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      )
                    ),
                    Text(
                      unit,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Colors.grey,
                      ),
    
                    ),
                  ],
                )
              ]
            )
          ]
        )
      )
    );
  }
}