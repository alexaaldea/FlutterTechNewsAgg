import 'package:http/http.dart' as http;
import 'package:webfeed/domain/rss_feed.dart';
import '../models/news_item.dart';

class RssService {
  // Fetch ONE feed and attach source name
  static Future<List<NewsItem>> fetchFeed(
      String url, String sourceName) async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final feed = RssFeed.parse(response.body);

      return (feed.items ?? [])
          .map((item) => NewsItem(
                item: item,
                sourceName: sourceName,
              ))
          .toList();
    } else {
      return [];
    }
  }

  // Fetch MULTIPLE feeds and combine them
  static Future<List<NewsItem>> fetchMultipleFeeds(
      List<Map<String, String>> sources) async {
    List<NewsItem> allItems = [];

    for (var source in sources) {
      final items = await fetchFeed(
        source['url']!,
        source['name']!,
      );
      allItems.addAll(items);
    }

    // Sort by date (newest first)
    allItems.sort((a, b) {
      final dateA = a.item.pubDate ?? DateTime(2000);
      final dateB = b.item.pubDate ?? DateTime(2000);
      return dateB.compareTo(dateA);
    });

    return allItems;
  }
}