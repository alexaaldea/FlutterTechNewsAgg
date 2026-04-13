import '../models/news_source.dart';

class NewsSourceService {
  static final List<NewsSource> defaultSources = [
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
    NewsSource(
      id: '5',
      name: 'Engadget',
      url: 'https://www.engadget.com/rss.xml',
    ),
    NewsSource(
      id: '6',
      name: 'MIT Technology Review',
      url: 'https://www.technologyreview.com/feed/',
    ),
    NewsSource(
      id: '7',
      name: 'Hacker News',
      url: 'https://hnrss.org/frontpage',
    ),
    NewsSource(
      id: '8',
      name: 'ZDNet',
      url: 'https://www.zdnet.com/news/rss.xml',
    ),
  ];
}