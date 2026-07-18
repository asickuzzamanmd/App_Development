import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('My Profile', style: TextStyle(color: Colors.black)),
          backgroundColor: Colors.amber,
          actions: [
            IconButton(icon: const Icon(Icons.add, color: Colors.black), onPressed: () {}),
            IconButton(icon: const Icon(Icons.settings, color: Colors.black), onPressed: () {}),
            IconButton(icon: const Icon(Icons.call, color: Colors.black), onPressed: () {}),
          ],
        ),
        body: const Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ProfileSection(
                icon: Icons.icecream_outlined,
                text: 'Ice cream is very delicious right?',
              ),
              SizedBox(height: 40),
              ProfileSection(
                icon: Icons.code,
                text: 'Programming is not boring if you love it',
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfileSection extends StatelessWidget {
  final IconData icon;
  final String text;

  const ProfileSection({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 70,
          backgroundColor: Colors.deepPurple.shade100,
          child: Icon(icon, size: 80, color: Colors.deepPurple.shade900),
        ),
        const SizedBox(height: 20),
        Text(
          text,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}