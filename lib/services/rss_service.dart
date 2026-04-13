import 'package:http/http.dart' as http;
import 'package:webfeed/domain/rss_feed.dart';
import '../models/news_item.dart';

class RssService {
  static Future<bool> isValidFeed(String url) async {
    try {
      final uri = Uri.tryParse(url);

      if (uri == null || (!uri.isScheme('http') && !uri.isScheme('https'))) {
        return false;
      }

      final response = await http.get(uri);

      if (response.statusCode != 200) {
        return false;
      }

      final feed = RssFeed.parse(response.body);

      if (feed.items == null || feed.items!.isEmpty) {
        return false;
      }

      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<List<NewsItem>> fetchFeed(
      String url, String sourceName) async {
    try {
      final uri = Uri.parse(url);
      final response = await http.get(uri);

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
    } catch (e) {
      return [];
    }
  }

  /// Fetch MULTIPLE feeds and combine them
  static Future<List<NewsItem>> fetchMultipleFeeds(
      List<Map<String, String>> sources) async {
    List<NewsItem> allItems = [];

    for (var source in sources) {
      try {
        final items = await fetchFeed(
          source['url']!,
          source['name']!,
        );
        allItems.addAll(items);
      } catch (e) {
        // skip broken source instead of crashing
        continue;
      }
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