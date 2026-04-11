import 'package:http/http.dart' as http;
import 'package:webfeed/domain/rss_feed.dart';

class RssService {
  static Future<RssFeed?> fetchTechCrunchFeed() async {
    const url = 'https://techcrunch.com/feed/';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      return RssFeed.parse(response.body);
    } else {
      return null;
    }
  }
}