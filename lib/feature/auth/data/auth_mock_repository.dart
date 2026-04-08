import 'package:new_app/core/storage/secure_storage.dart';
import 'package:new_app/feature/auth/data/auth_repository.dart';
import 'package:new_app/feature/auth/mock/user_mock.dart';
import 'package:new_app/feature/auth/model/user_model.dart';

class AuthMockRepository extends AuthRepository {
  AuthMockRepository(this.storge);
  final SecureStorage storge;
  @override
  Future<UserModel> getCurrentUser() {
    // TODO: implement getCurrentUser
    throw UnimplementedError();
  }

  @override
  Future<UserModel> login({required String email, required String password}) {
    // TODO: implement login
    throw UnimplementedError();
  }

  @override
  Future<void> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) {
    try {
      final user = UserMock.user.copyWith(
        name: name,
        email: email,
        phone: phone,
      );
      storge.setToken('token');

      return Future.value(user);
    } catch (e) {
      return Future.error(e);
    }
  }
}
