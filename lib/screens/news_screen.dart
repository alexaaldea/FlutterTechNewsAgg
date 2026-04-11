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
        title: const Text('TechCrunch News'),
      ),
      body: FutureBuilder<RssFeed?>(
        future: _feed,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data == null) {
            return const Center(child: Text('Failed to load feed'));
          }

          final items = snapshot.data!.items;

          if (items == null || items.isEmpty) {
            return const Center(child: Text('No articles found'));
          }

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final item = items[index];

              return ListTile(
                title: Text(item.title ?? 'No title'),
                subtitle: Text(item.pubDate?.toString() ?? ''),
              );
            },
          );
        },
      ),
    );
  }
}