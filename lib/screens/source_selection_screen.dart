import 'package:flutter/material.dart';
import '../models/news_source.dart';
import '../services/news_source_service.dart';
import '../services/user_service.dart';
import '../services/storage_service.dart';
import '../services/user_service.dart';

class SourceSelectionScreen extends StatefulWidget {
  const SourceSelectionScreen({super.key});

  @override
  State<SourceSelectionScreen> createState() =>
      _SourceSelectionScreenState();
}

class _SourceSelectionScreenState extends State<SourceSelectionScreen> {
  final List<NewsSource> sources = NewsSourceService.sources;

  late Set<String> selectedSourceIds;

  @override
  void initState() {
    super.initState();

    final currentUser = UserService.getCurrentUser();

    // Load user's existing subscriptions
    selectedSourceIds =
        currentUser != null
            ? currentUser.subscribedSourceIds.toSet()
            : {};
  }

  void _toggleSelection(String sourceId, bool isSelected) async {
  setState(() {
    if (isSelected) {
      selectedSourceIds.add(sourceId);
    } else {
      selectedSourceIds.remove(sourceId);
    }
  });

  final user = UserService.getCurrentUser();

  if (user != null) {
    user.subscribedSourceIds = selectedSourceIds.toList();

    await UserService.updateUser(user); // 🔥 SAVE
  }
}

  @override
  Widget build(BuildContext context) {
    final user = UserService.getCurrentUser();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          user != null
              ? '${user.name} - Subscriptions'
              : 'Select Sources',
        ),
      ),
      body: ListView.builder(
        itemCount: sources.length,
        itemBuilder: (context, index) {
          final source = sources[index];
          final isSelected =
              selectedSourceIds.contains(source.id);

          return CheckboxListTile(
            title: Text(source.name),
            value: isSelected,
            onChanged: (value) {
              _toggleSelection(source.id, value ?? false);
            },
          );
        },
      ),
    );
  }
}