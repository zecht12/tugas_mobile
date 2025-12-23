// ignore_for_file: avoid_print

import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_model.dart';

class DataService {
  static const String _userKey = 'user_session_data';

  Future<bool> saveUserSession(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();
    String userJson = user.toJson();
    print("DataService: Menyimpan data ke lokal JSON -> $userJson");
    return await prefs.setString(_userKey, userJson);
  }

  Future<UserModel?> getUserSession() async {
    final prefs = await SharedPreferences.getInstance();
    String? userJson = prefs.getString(_userKey);
    if (userJson != null) {
      print("DataService: Membaca data dari lokal JSON -> $userJson");
      return UserModel.fromJson(userJson);
    }
    return null;
  }

  Future<bool> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    return await prefs.remove(_userKey);
  }
}