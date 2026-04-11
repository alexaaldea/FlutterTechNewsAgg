import '../models/news_source.dart';

class NewsSourceService {
  static final List<NewsSource> sources = [
    NewsSource(
      id: '1',
      name: 'TechCrunch',
      url: 'https://techcrunch.com/feed/',
    ),
    NewsSource(
      id: '2',
      name: 'The Verge',
      url: 'https://www.theverge.com/rss/index.xml',
    ),
    NewsSource(
      id: '3',
      name: 'Wired',
      url: 'https://www.wired.com/feed/rss',
    ),
    NewsSource(
      id: '4',
      name: 'Ars Technica',
      url: 'http://feeds.arstechnica.com/arstechnica/index',
    ),
  ];
}