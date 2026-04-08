// lib/feature/auth/data/auth_api_repository.dart

import 'package:dio/dio.dart';
import 'package:new_app/core/error/dio_error_handler.dart';
import 'package:new_app/core/error/failures.dart';
import 'package:new_app/core/storage/secure_storage.dart';
import 'package:new_app/feature/auth/data/auth_repository.dart';
import 'package:new_app/feature/auth/model/user_model.dart';
// ... other imports

class AuthApiRepository implements AuthRepository {
  AuthApiRepository(this._dio, this._storage);
  final Dio _dio;
  final SecureStorage _storage;

  @override
  Future<UserModel> login({
    required String email,
    required String password,
  }) async {
    try {
      print("Logging in with email: $email, password: $password");
      final result = await _dio.post(
        '/login',
        data: {'email': email, 'password': password},
      );
      print("Login response: ${result.data}");
      final user = UserModel.fromJson(result.data);
      // If your backend returns token here → save it
      await _storage.setToken(result.data['token']);

      return user;
    } on DioException catch (e) {
      throw DioErrorHandler.toFailure(e); // ← key line
    } catch (e) {
      throw UnexpectedFailure("Unexpected error during login: $e");
    }
  }

  @override
  Future<UserModel> register({
    required String name,
    required String email,
    required String phone,
    required String password,
  }) async {
    print("Registering user : $email, $name, $phone, $password");
    try {
      final result = await _dio.post(
        '/register',
        data: {
          'name': name,
          'email': email,
          'phone': phone,
          'password': password,
        },
      );

      print("Register response: ${result.data}");

      final user = UserModel.fromJson(result.data['user']);
      print("User saved: $user");
      await _storage.setToken(result.data['token']);
      await _storage.setUser(user);
      print("User saved: $user");
      return user;
    } on DioException catch (e) {
      throw DioErrorHandler.toFailure(e); // ← key line
    } catch (e) {
      throw UnexpectedFailure("Unexpected error during register: $e");
    }
  }

  @override
  Future<UserModel> getCurrentUser() {
    // TODO: implement getCurrentUser
    throw UnimplementedError();
  }

  @override
  Future<void> logout() {
    // TODO: implement logout
    throw UnimplementedError();
  }

  // same pattern for other methods...
}
