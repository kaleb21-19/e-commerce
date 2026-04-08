import 'package:dio/dio.dart';
import 'package:new_app/core/storage/secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'dio_clinet.g.dart';

@riverpod
Dio dio(DioRef ref) {
  final dio = Dio(
    BaseOptions(
      baseUrl: "https://supermoral-raymond-nonirradiated.ngrok-free.dev/api",
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
    ),
  );
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        // Here we use the 'ref' to reach into another provider!
        final storage = ref.read(secureStorageProvider);
        final token = await storage.getToken();

        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (e, handler) {
        // Centralized error handling (e.g., global logging)
        return handler.next(e);
      },
    ),
  );

  return dio;
}
