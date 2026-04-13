import 'package:flutter/material.dart';
import '../models/news_source.dart';
import '../services/news_source_service.dart';
import '../services/user_service.dart';
import '../services/rss_service.dart'; 

class SourceSelectionScreen extends StatefulWidget {
  const SourceSelectionScreen({super.key});

  @override
  State<SourceSelectionScreen> createState() =>
      _SourceSelectionScreenState();
}

class _SourceSelectionScreenState
    extends State<SourceSelectionScreen> {
  late Set<String> selectedSourceIds;
  List<NewsSource> allSources = [];

  @override
  void initState() {
    super.initState();

    final user = UserService.getCurrentUser();

    selectedSourceIds =
        user != null ? user.subscribedSourceIds.toSet() : {};

    _loadSources();
  }

  void _loadSources() {
    final user = UserService.getCurrentUser();

    allSources = [
      ...NewsSourceService.defaultSources,
      ...(user?.customSources ?? []),
    ];
  }

  void _showErrorDialog(String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Invalid RSS Feed"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  void _showAddSourceDialog() {
    final nameController = TextEditingController();
    final urlController = TextEditingController();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Add Custom Source"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                hintText: "Name",
              ),
            ),
            TextField(
              controller: urlController,
              decoration: const InputDecoration(
                hintText: "RSS URL",
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () async {
              final name = nameController.text.trim();
              final url = urlController.text.trim();

              if (name.isEmpty || url.isEmpty) {
                _showErrorDialog("Please fill in all fields.");
                return;
              }

              final isValid = await RssService.isValidFeed(url);

              if (!isValid) {
                _showErrorDialog(
                    "The link is not a valid RSS feed.");
                return;
              }

              final user = UserService.getCurrentUser();

              if (user != null) {
                final newSource = NewsSource(
                  id: DateTime.now().toString(),
                  name: name,
                  url: url,
                );

                user.customSources.add(newSource);
                user.subscribedSourceIds.add(newSource.id);

                await UserService.updateUser(user);

                setState(() {
                  _loadSources();
                  selectedSourceIds.add(newSource.id);
                });
              }

              Navigator.pop(context);
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  void _toggleSelection(String sourceId, bool isSelected) async {
    final user = UserService.getCurrentUser();

    if (user == null) return;

    setState(() {
      if (isSelected) {
        selectedSourceIds.add(sourceId);
      } else {
        selectedSourceIds.remove(sourceId);
      }
    });

    user.subscribedSourceIds = selectedSourceIds.toList();
    await UserService.updateUser(user);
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
        itemCount: allSources.length,
        itemBuilder: (context, index) {
          final source = allSources[index];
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
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddSourceDialog,
        tooltip: 'Add RSS Source',
        child: const Icon(Icons.add),
      ),
    );
  }
}