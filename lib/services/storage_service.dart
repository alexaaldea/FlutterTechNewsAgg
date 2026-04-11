import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class StorageService {
  static const String usersKey = 'users';
  static const String currentUserKey = 'current_user_id';

  // SAVE USERS
  static Future<void> saveUsers(List<User> users) async {
    final prefs = await SharedPreferences.getInstance();

    final jsonList = users.map((u) => u.toJson()).toList();

    prefs.setString(usersKey, jsonEncode(jsonList));
  }

  // LOAD USERS
  static Future<List<User>> loadUsers() async {
    final prefs = await SharedPreferences.getInstance();

    final data = prefs.getString(usersKey);

    if (data == null) return [];

    final List decoded = jsonDecode(data);

    return decoded.map((e) => User.fromJson(e)).toList();
  }

  // SAVE CURRENT USER
  static Future<void> saveCurrentUserId(String id) async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString(currentUserKey, id);
  }

  // GET CURRENT USER ID
  static Future<String?> getCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(currentUserKey);
  }
}