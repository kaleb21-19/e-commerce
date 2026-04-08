// // core/presentation/error/error_handler.dart
// import 'package:flutter/material.dart';
// import '../../network/exception/network_exceptions.dart';

// class ErrorHandler {
//   /// Shows a snackbar with the error message.
//   static void showSnackBar(BuildContext context, String message) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text(message),
//         backgroundColor: Colors.red,
//         behavior: SnackBarBehavior.floating,
//       ),
//     );
//   }

//   /// Handles a network exception and shows appropriate UI feedback.
//   /// If fieldErrors are present, you can pass them to a form for inline display.
//   static void handleNetworkException(BuildContext context, NetworkException e) {
//     if (e is ValidationException) {
//       // For validation errors, you might want to display them inline.
//       // You can pass the fieldErrors back to the form via a provider or callback.
//       // For now, we show a general message.
//       showSnackBar(context, e.userFriendlyMessage);
//     } else if (e is UnauthorizedException) {
//       showSnackBar(context, 'Your session has expired. Please log in again.');
//       // Optionally trigger logout and redirect
//     } else if (e is NetworkConnectionException) {
//       showSnackBar(
//         context,
//         'No internet connection. Please check your network.',
//       );
//     } else if (e is ServerException) {
//       showSnackBar(context, 'Server error. Please try again later.');
//     } else {
//       showSnackBar(context, e.userFriendlyMessage);
//     }
//   }

//   /// For forms: you can use the fieldErrors to update a form state provider.
//   static Map<String, String> getFieldErrors(NetworkException e) {
//     if (e is ValidationException) {
//       return e.fieldErrors.map((key, value) => MapEntry(key, value.join('\n')));
//     } else if (e is BadRequestException) {
//       return e.fieldErrors.map((key, value) => MapEntry(key, value.join('\n')));
//     }
//     return {};
//   }
// }
