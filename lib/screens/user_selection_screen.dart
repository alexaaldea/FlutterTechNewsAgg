import 'package:flutter/material.dart';
import '../services/user_service.dart';
import '../models/user.dart';
import 'home_screen.dart';

class UserSelectionScreen extends StatelessWidget {
  const UserSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<User> users = UserService.users;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Select User'),
      ),
      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];

          return ListTile(
            title: Text(user.name),
            leading: const Icon(Icons.person),
            onTap: () {
              // Set current user in memory
              UserService.setCurrentUser(user);

              // Navigate to Home
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const HomeScreen(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}