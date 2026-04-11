import 'package:webfeed/domain/rss_item.dart';

class NewsItem {
  final RssItem item;
  final String sourceName;

  NewsItem({
    required this.item,
    required this.sourceName,
  });
}