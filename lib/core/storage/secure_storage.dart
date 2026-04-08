import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:new_app/feature/auth/model/user_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'secure_storage.g.dart';

class SecureStorage {
  final FlutterSecureStorage _storage = FlutterSecureStorage();
  final String _key = 'tofbhmefg';
  //final String _refreshKey = 'refresh_token';
  final String _userKey = 'user';
  //final String _languageKey = 'language';
  // final String _themeKey = 'theme';
  final String _isFirstTimeKey = 'is_first_time';
  final String _isOnboardingCompleteKey = 'ihgsfs_onboarding_complete';
  final String _firstNameKey = 'first_name';
  final String _lastNameKey = 'last_name';
  final String _emailKey = 'email';
  final String _phoneKey = 'phone';

  Future<void> firstTime() async {
    await _storage.write(key: _isFirstTimeKey, value: 'true');
  }

  Future<bool> isFirstTime() async {
    final value = await _storage.read(key: _isFirstTimeKey);
    return value == 'true';
  }

  Future<void> onboardingComplete() async {
    await _storage.write(key: _isOnboardingCompleteKey, value: 'true');
  }

  Future<bool> isOnboardingComplete() async {
    final value = await _storage.read(key: _isOnboardingCompleteKey);
    return value == 'true';
  }

  Future<void> setToken(String token) async {
    await _storage.write(key: _key, value: token);
  }

  Future<String?> getToken() async {
    return await _storage.read(key: _key);
  }

  //set user
  Future<void> setUser(UserModel user) async {
    await _storage.write(key: _userKey, value: user.toJson().toString());
  }

  // Future<UserModel?> getUser() async {
  //   final user = await _storage.read(key: _userKey);
  //   if (user != null) {
  //     return UserModel.fromJson(user);
  //   }
  //   return null;
  // }

  Future<bool> hasUserData() async {
    final user = await _storage.read(key: _userKey);
    final firstName = await _storage.read(key: _firstNameKey);
    final lastName = await _storage.read(key: _lastNameKey);
    final email = await _storage.read(key: _emailKey);
    final phone = await _storage.read(key: _phoneKey);
    return user != null &&
        firstName != null &&
        lastName != null &&
        email != null &&
        phone != null;
  }

  Future<void> clearUserData() async {
    await _storage.delete(key: _userKey);
    await _storage.delete(key: _firstNameKey);
    await _storage.delete(key: _lastNameKey);
    await _storage.delete(key: _emailKey);
    await _storage.delete(key: _phoneKey);
  }
}

@riverpod
SecureStorage secureStorage(Ref ref) {
  return SecureStorage();
}
