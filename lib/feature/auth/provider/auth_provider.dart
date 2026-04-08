import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:new_app/app/startup/startup_provider.dart';
import 'package:new_app/feature/auth/data/auth_repository.dart';
import 'package:new_app/feature/auth/model/user_model.dart';

part 'auth_provider.g.dart';

@riverpod
class Auth extends _$Auth {
  @override
  FutureOr<UserModel?> build() {
    return null;
  }

  Future<void> login({required String email, required String password}) async {
    try {
      state = const AsyncValue.loading();
      final user = await ref
          .read(authRepositoryProvider)
          .login(email: email, password: password);
      ref.invalidate(stratUpProvider);
      state = AsyncValue.data(user);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> register({
    required String email,
    required String password,
    required String name,
    required String phone,
  }) async {
    try {
      state = const AsyncValue.loading();
      final user = await ref
          .read(authRepositoryProvider)
          .register(name: name, email: email, phone: phone, password: password);
      ref.invalidate(stratUpProvider);
      state = AsyncValue.data(user);
    } catch (e) {
      state = AsyncValue.error(e, StackTrace.current);
    }
  }

  Future<void> logout() async {}
}
