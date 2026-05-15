import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Profile")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const CircleAvatar(radius: 50, child: Text("KL")), // [cite: 42]
            const SizedBox(height: 10),
            const Text(
              "KINEY LAUREN EGBE",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ), // [cite: 39]
            const Text("Student ID: LMUI250830"), // [cite: 40]
            const Text("Software Engineering"), // [cite: 41]
            const Padding(
              padding: EdgeInsets.all(20.0),
              child: Text(
                "I am a software engineering student passionate about frontend web and mobile development.",
                textAlign: TextAlign.center,
              ), // [cite: 43]
            ),
            const Text(
              "Goals for this Semester:",
              style: TextStyle(fontWeight: FontWeight.bold),
            ), // [cite: 44]
            const Text("1. Master Flutter state management"),
            const Text("2. Complete my Final Year project"),
            const Text("3. Achieve a GPA above 3.5"),
          ],
        ),
      ),
    );
  }
}
