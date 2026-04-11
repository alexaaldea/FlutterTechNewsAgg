class User {
  final String id;
  final String name;
  List<String> subscribedSourceIds;

  User({
    required this.id,
    required this.name,
    List<String>? subscribedSourceIds,
  }) : subscribedSourceIds = subscribedSourceIds ?? [];

  // 🔥 Convert to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'subscribedSourceIds': subscribedSourceIds,
    };
  }

  // 🔥 From JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      subscribedSourceIds:
          List<String>.from(json['subscribedSourceIds'] ?? []),
    );
  }
}