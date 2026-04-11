import 'package:flutter/material.dart';
import '../services/rss_service.dart';
import '../services/user_service.dart';
import '../services/news_source_service.dart';
import '../models/news_item.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  late Future<List<NewsItem>> _news;

  @override
  void initState() {
    super.initState();

    final user = UserService.getCurrentUser();

    if (user == null || user.subscribedSourceIds.isEmpty) {
      _news = Future.value([]);
    } else {
      // Build list of sources with url + name
      final sources = NewsSourceService.sources
          .where((source) =>
              user.subscribedSourceIds.contains(source.id))
          .map((source) => {
                'url': source.url,
                'name': source.name,
              })
          .toList();

      _news = RssService.fetchMultipleFeeds(sources);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Your News Feed'),
      ),
      body: FutureBuilder<List<NewsItem>>(
        future: _news,
        builder: (context, snapshot) {
          // ⏳ Loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          // ❌ No data
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(
              child: Text('No news available. Select sources first.'),
            );
          }

          final items = snapshot.data!;

          // ✅ Feed list
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final newsItem = items[index];

              final title = newsItem.item.title ?? 'No title';
              final date =
                  newsItem.item.pubDate?.toString() ?? 'No date';
              final source = newsItem.sourceName;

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
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        source,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(date),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}