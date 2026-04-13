import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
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
      final allSources = [
        ...NewsSourceService.defaultSources,
        ...user.customSources,
      ];

      final selectedSources = allSources
          .where((s) =>
              user.subscribedSourceIds.contains(s.id))
          .map((s) => {'url': s.url, 'name': s.name})
          .toList();

      _news = RssService.fetchMultipleFeeds(selectedSources);
    }
  }

  Future<void> _openUrl(String? url) async {
    if (url == null) return;

    final uri = Uri.parse(url);

    await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your News Feed')),

      body: FutureBuilder<List<NewsItem>>(
        future: _news,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Colors.blueAccent,
              ),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.isEmpty) {
            return const Center(
              child: Text(
                'No news yet.\nSelect sources first.',
                textAlign: TextAlign.center,
              ),
            );
          }

          final items = snapshot.data!;

          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final newsItem = items[index];

              final title =
                  newsItem.item.title ?? 'No title';
              final date =
                  newsItem.item.pubDate?.toString() ??
                      'No date';
              final source = newsItem.sourceName;
              final link = newsItem.item.link;

              return Card(
                margin: const EdgeInsets.symmetric(
                    horizontal: 10, vertical: 8),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Text(
                        source,
                        style: const TextStyle(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        date,
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 12,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton.icon(
                          icon: const Icon(
                              Icons.open_in_new),
                          label: const Text("Read"),
                          onPressed: () =>
                              _openUrl(link),
                        ),
                      ),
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