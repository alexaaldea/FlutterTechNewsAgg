import '../models/user.dart';
import 'storage_service.dart';

class UserService {
  static List<User> users = [];
  static User? currentUser;

  static Future<void> init() async {
  users = await StorageService.loadUsers();

  // ❌ REMOVE hardcoded users completely
  // ✔️ only create empty list if first run

  final currentId = await StorageService.getCurrentUserId();

  if (currentId != null && users.isNotEmpty) {
    currentUser = users.firstWhere(
      (u) => u.id == currentId,
      orElse: () => users.first,
    );
  }
}

  static void setCurrentUser(User user) {
    currentUser = user;
    StorageService.saveCurrentUserId(user.id);
  }

  static Future<void> updateUser(User user) async {
    final index = users.indexWhere((u) => u.id == user.id);

    if (index != -1) {
      users[index] = user;
      await StorageService.saveUsers(users);
    }
  }

  // ✅ ADD THIS (fix for your crash)
  static User? getCurrentUser() {
    return currentUser;
  }

  static Future<void> addUser(String name) async {
  final newUser = User(
    id: DateTime.now().millisecondsSinceEpoch.toString(),
    name: name,
  );

  users.add(newUser);
  await StorageService.saveUsers(users);
}

static Future<void> deleteUser(String id) async {
  users.removeWhere((u) => u.id == id);

  // if deleted user is current user → reset
  if (currentUser?.id == id) {
    currentUser = users.isNotEmpty ? users.first : null;

    if (currentUser != null) {
      await StorageService.saveCurrentUserId(currentUser!.id);
    }
  }

  await StorageService.saveUsers(users);
}
}