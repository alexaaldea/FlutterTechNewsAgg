import 'package:flutter/material.dart';
import '../services/user_service.dart';
import 'source_selection_screen.dart';
import 'news_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = UserService.getCurrentUser();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Center(
  child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Text(
        user != null
            ? 'Welcome, ${user.name}!'
            : 'No user selected',
        style: const TextStyle(fontSize: 20),
      ),
      const SizedBox(height: 30),

      ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const SourceSelectionScreen(),
            ),
          );
        },
        child: const Text('Choose News Sources'),
      ),
    ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const NewsScreen(),
          ),
      );
    },
      child: const Text('View Tech News'),
  ),
    ],
  ),
),
    );
  }
}