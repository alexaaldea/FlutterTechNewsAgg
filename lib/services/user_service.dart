import '../models/user.dart';
import 'storage_service.dart';

class UserService {
  static List<User> users = [];
  static User? currentUser;

  static Future<void> init() async {
    users = await StorageService.loadUsers();

    if (users.isEmpty) {
      users = [
        User(id: '1', name: 'Alice'),
        User(id: '2', name: 'Bob'),
      ];

      await StorageService.saveUsers(users);
    }

    final currentId = await StorageService.getCurrentUserId();

    if (currentId != null) {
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
}