// lib/core/dio_error_handler.dart
import 'dart:io';
import 'package:dio/dio.dart';
import 'failures.dart';

class DioErrorHandler {
  static Failure toFailure(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const ServerFailure("Connection timeout. Please try again.");

      case DioExceptionType.connectionError:
      case DioExceptionType.unknown:
        if (error.error is SocketException ||
            error.message?.contains('lookup') == true) {
          return const NetworkFailure();
        }
        return UnexpectedFailure(error.message ?? "Unknown error");

      case DioExceptionType.cancel:
        return const UnexpectedFailure("Request was cancelled.");

      case DioExceptionType.badCertificate:
        return const ServerFailure("Security error (bad certificate).");

      case DioExceptionType.badResponse:
        return _fromResponse(error.response);

      default:
        return UnexpectedFailure(error.message ?? "Unknown Dio error");
    }
  }

  static Failure _fromResponse(Response? res) {
    if (res == null) return const ServerFailure("No response from server.");

    final status = res.statusCode;
    final data = res.data;
    final message = _extractMessage(data) ?? _defaultMessage(status);

    switch (status) {
      case 400:
        return ServerFailure(message ?? "Bad request.");
      case 401:
        return UnauthorizedFailure(message);
      case 403:
        return ServerFailure(message ?? "Access denied.");
      case 404:
        return ServerFailure(message ?? "Resource not found.");
      case 422:
        return _handleValidation(data, message);
      case 429:
        return ServerFailure(message ?? "Too many requests. Try again later.");
      case 500:
      case 502:
      case 503:
      case 504:
        return ServerFailure("Server is having issues. Please try again soon.");
      default:
        return ServerFailure(message ?? "Error $status");
    }
  }

  static String? _extractMessage(dynamic data) {
    if (data == null) return null;
    if (data is String) return data;
    if (data is! Map<String, dynamic>) return null;

    if (data['message'] is String && data['message'].toString().isNotEmpty) {
      return data['message'] as String;
    }
    if (data['error'] is String && data['error'].toString().isNotEmpty) {
      return data['error'] as String;
    }
    return null;
  }

  static String _defaultMessage(int? code) =>
      code != null ? "Server error ($code)" : "Server error";

  static ValidationFailure _handleValidation(dynamic data, String? fallback) {
    if (data is! Map<String, dynamic> || data['errors'] == null) {
      return ValidationFailure(fallback ?? "Validation failed.");
    }

    final errorsMap = data['errors'] as Map;
    final fieldErrors = <String, List<String>>{};

    errorsMap.forEach((key, value) {
      if (value is List) {
        fieldErrors[key] = value.cast<String>();
      } else if (value is String) {
        fieldErrors[key] = [value];
      }
    });

    final firstMessage =
        fieldErrors.values.expand((e) => e).firstOrNull ??
        fallback ??
        "Validation failed.";
    return ValidationFailure(firstMessage, fieldErrors: fieldErrors);
  }
}
