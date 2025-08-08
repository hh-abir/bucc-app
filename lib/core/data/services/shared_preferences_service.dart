import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:bucc_app/features/auth/domain/entities/user.dart';
import 'package:bucc_app/features/routine/domain/entities/course_model.dart';

class SharedPreferencesService {
  static const _userKey = 'user_key';
  static const _darkModeKey = 'dark_mode_key';
  static const _addedCoursesKey = 'added_courses_key';

  Future<void> saveUser(User user) async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = jsonEncode(user.toJson());
    await prefs.setString(_userKey, userJson);
  }

  Future<User?> getUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    if (userJson != null) {
      return User.fromJson(jsonDecode(userJson));
    }
    return null;
  }

  Future<void> removeUser() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
  }

  Future<void> saveDarkMode(bool isDarkMode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, isDarkMode);
  }

  Future<bool> getDarkMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_darkModeKey) ?? false;
  }

  Future<void> saveAddedCourses(List<Course> courses) async {
    final prefs = await SharedPreferences.getInstance();
    final coursesJson = jsonEncode(courses.map((c) => c.toJson()).toList());
    await prefs.setString(_addedCoursesKey, coursesJson);
  }

  Future<List<Course>> getAddedCourses() async {
    final prefs = await SharedPreferences.getInstance();
    final coursesJson = prefs.getString(_addedCoursesKey);
    if (coursesJson != null) {
      final List<dynamic> decoded = jsonDecode(coursesJson);
      return decoded.map((json) => Course.fromJson(json)).toList();
    }
    return [];
  }
}
