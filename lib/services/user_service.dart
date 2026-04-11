import '../models/user.dart';

class UserService {
  // Hardcoded users
  static final List<User> users = [
    User(id: '1', name: 'Alice'),
    User(id: '2', name: 'Bob'),
  ];

  // Current selected user (in memory only)
  static User? currentUser;

  static void setCurrentUser(User user) {
    currentUser = user;
  }

  static User? getCurrentUser() {
    return currentUser;
  }
}