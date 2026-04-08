import 'package:flutter/material.dart';
import 'package:new_app/core/storage/secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'startup_provider.g.dart';

enum AppStartupStatus {
  loading,
  onboardingRequired,
  unauthenticated,
  authenticated,
  forceUpdate,
  error,
}

@riverpod
class StratUp extends _$StratUp {
  @override
  Future<AppStartupStatus> build() async {
    return _performStartupChecks();
  }

  Future<AppStartupStatus> _performStartupChecks() async {
    debugPrint('STARTUP: Beginning checks');

    try {
      final storage = ref.read(secureStorageProvider);

      debugPrint('STARTUP: Reading onboarding status...');
      final isOnboardingCompleted = await storage.isOnboardingComplete();
      debugPrint('STARTUP: Onboarding completed? $isOnboardingCompleted');

      if (!isOnboardingCompleted) {
        debugPrint('STARTUP: Returning onboardingRequired');
        return AppStartupStatus.onboardingRequired;
      }

      debugPrint('STARTUP: Reading token...');
      final token = await storage.getToken();
      debugPrint('STARTUP: Token exists? ${token != null && token.isNotEmpty}');

      if (token == null || token.isEmpty) {
        debugPrint('STARTUP: Returning unauthenticated');
        return AppStartupStatus.unauthenticated;
      }

      debugPrint('STARTUP: Returning authenticated');
      return AppStartupStatus.authenticated;
    } catch (e, stack) {
      debugPrint('STARTUP ERROR: $e');
      debugPrint('STACK: $stack');
      return AppStartupStatus.error;
    }
  }
}
