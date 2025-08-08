
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:bucc_app/core/data/services/shared_preferences_service.dart';
import '../../domain/entities/user.dart';

final userProvider = StateNotifierProvider<UserNotifier, User?>((ref) {
  return UserNotifier();
});

class UserNotifier extends StateNotifier<User?> {
  UserNotifier() : super(null) {
    _loadUser();
  }

  Future<void> _loadUser() async {
    state = await SharedPreferencesService().getUser();
  }

  void setUser(User? user) {
    state = user;
  }
}
