import 'package:flutter/material.dart';
import '../services/user_service.dart';
import '../models/user.dart';
import 'home_screen.dart';

class UserSelectionScreen extends StatefulWidget {
  const UserSelectionScreen({super.key});

  @override
  State<UserSelectionScreen> createState() =>
      _UserSelectionScreenState();
}

class _UserSelectionScreenState
    extends State<UserSelectionScreen> {
  List<User> users = [];

  @override
  void initState() {
    super.initState();
    users = UserService.users;
  }

  void _refresh() {
    setState(() {
      users = UserService.users;
    });
  }

  void _showAddUserDialog() {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add User"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: "Enter user name",
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              final name = controller.text.trim();

              if (name.isNotEmpty) {
                await UserService.addUser(name);
                _refresh();
              }

              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Select User')),

      body: ListView.builder(
        itemCount: users.length,
        itemBuilder: (context, index) {
          final user = users[index];

          return Card(
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blueAccent,
                child: Text(user.name[0].toUpperCase()),
              ),
              title: Text(user.name),

              trailing: IconButton(
                icon: const Icon(Icons.delete,
                    color: Colors.redAccent),
                onPressed: () async {
                  await UserService.deleteUser(user.id);
                  _refresh();
                },
              ),

              onTap: () {
                UserService.setCurrentUser(user);

                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HomeScreen(),
                  ),
                );
              },
            ),
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _showAddUserDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}