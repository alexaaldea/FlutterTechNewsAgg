import 'news_source.dart';

class User {
  final String id;
  final String name;
  List<String> subscribedSourceIds;
  List<NewsSource> customSources; // 🔥 NEW

  User({
    required this.id,
    required this.name,
    List<String>? subscribedSourceIds,
    List<NewsSource>? customSources,
  })  : subscribedSourceIds = subscribedSourceIds ?? [],
        customSources = customSources ?? [];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'subscribedSourceIds': subscribedSourceIds,
      'customSources': customSources
          .map((s) => {
                'id': s.id,
                'name': s.name,
                'url': s.url,
              })
          .toList(),
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      subscribedSourceIds:
          List<String>.from(json['subscribedSourceIds'] ?? []),
      customSources: (json['customSources'] as List?)
              ?.map((e) => NewsSource(
                    id: e['id'],
                    name: e['name'],
                    url: e['url'],
                  ))
              .toList() ??
          [],
    );
  }
}