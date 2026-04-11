import 'package:flutter/material.dart';
import '../services/user_service.dart';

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
        child: Text(
          user != null
              ? 'Welcome, ${user.name}!'
              : 'No user selected',
          style: const TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}