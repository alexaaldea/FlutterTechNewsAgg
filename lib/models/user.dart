class User {
  final String id;
  final String name;

  // NEW: store subscribed source IDs
  List<String> subscribedSourceIds;

  User({
    required this.id,
    required this.name,
    List<String>? subscribedSourceIds,
  }) : subscribedSourceIds = subscribedSourceIds ?? [];
}