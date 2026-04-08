import 'package:new_app/core/network/dio_clinet.dart';
import 'package:new_app/core/storage/secure_storage.dart';
import 'package:new_app/feature/auth/data/auth_api_repository.dart';
import 'package:new_app/feature/auth/model/user_model.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'auth_repository.g.dart';

abstract class AuthRepository {
  Future<UserModel> login({required String email, required String password});
  Future<UserModel> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  });
  Future<void> logout();
  Future<UserModel> getCurrentUser();
}

@riverpod
AuthRepository authRepository(AuthRepositoryRef ref) {
  final storge = ref.read(secureStorageProvider);
  final dio = ref.read(dioProvider);
  return AuthApiRepository(dio, storge);
}
