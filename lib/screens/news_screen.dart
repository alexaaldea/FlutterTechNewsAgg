import 'package:flutter/material.dart';
import 'package:webfeed/domain/rss_feed.dart';
import '../services/rss_service.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late Future<RssFeed?> _feed;

  @override
  void initState() {
    super.initState();
    _feed = RssService.fetchTechCrunchFeed();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TechCrunch Feed'),
      ),
      body: FutureBuilder<RssFeed?>(
        future: _feed,
        builder: (context, snapshot) {
          // ⏳ Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ❌ Error
          if (snapshot.hasError) {
            return const Center(child: Text('Error loading feed'));
          }

          // ❌ No data
          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('No data available'));
          }

          final items = snapshot.data!.items;

          if (items == null || items.isEmpty) {
            return const Center(child: Text('No articles found'));
          }

          // ✅ Feed list
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];

              final title = item.title ?? 'No title';
              final date = item.pubDate?.toString() ?? 'No date';

              return Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                child: ListTile(
                  title: Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(date),
                ),
              );
            },
          );
        },
      ),
    );
  }
}