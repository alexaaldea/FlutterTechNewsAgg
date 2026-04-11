import 'package:flutter/material.dart';
import '../models/news_source.dart';
import '../services/news_source_service.dart';

class SourceSelectionScreen extends StatefulWidget {
  const SourceSelectionScreen({super.key});

  @override
  State<SourceSelectionScreen> createState() =>
      _SourceSelectionScreenState();
}

class _SourceSelectionScreenState extends State<SourceSelectionScreen> {
  final List<NewsSource> sources = NewsSourceService.sources;

  final Set<String> selectedSourceIds = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select News Sources'),
      ),
      body: ListView.builder(
        itemCount: sources.length,
        itemBuilder: (context, index) {
          final source = sources[index];
          final isSelected = selectedSourceIds.contains(source.id);

          return CheckboxListTile(
            title: Text(source.name),
            value: isSelected,
            onChanged: (value) {
              setState(() {
                if (value == true) {
                  selectedSourceIds.add(source.id);
                } else {
                  selectedSourceIds.remove(source.id);
                }
              });
            },
          );
        },
      ),
    );
  }
}