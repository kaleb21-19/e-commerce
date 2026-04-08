import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:new_app/app/router/route_path.dart';
import 'package:new_app/app/startup/startup_provider.dart';
import 'package:new_app/feature/OrderDetailScreen.dart';
import 'package:new_app/feature/OrdersScreen.dart';
import 'package:new_app/feature/ProductDetailScreen.dart';
import 'package:new_app/feature/auth/presentaion/login_screen.dart';
import 'package:new_app/feature/auth/presentaion/register_screen.dart';
import 'package:new_app/feature/home/presentaion/home_screen.dart';
import 'package:new_app/feature/onboarding/onboarding_screen.dart';
import 'package:new_app/feature/profile/presentaion/profile_screen.dart';
import 'package:new_app/feature/splash%20/presentaion/splash_screen.dart';
import 'package:new_app/utils/constatnts/bottom_nav_bar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
part 'app_router.g.dart';

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  final startupAsync = ref.watch(stratUpProvider);

  return GoRouter(
    initialLocation: RoutePath.splash,
    debugLogDiagnostics: true, // helpful for debugging redirects

    redirect: (context, state) {
      print('REDIRECT TRIGGERED | current path: ${state.uri.path}');
      print(
        'Startup status: ${startupAsync.valueOrNull} (isLoading: ${startupAsync.isLoading})',
      );

      return startupAsync.when(
        data: (status) {
          print('REDIRECT - status = $status');

          final path = state.uri.path;

          if (status == AppStartupStatus.loading) {
            print('loading → stay splash');
            return path == RoutePath.splash ? null : RoutePath.splash;
          }

          if (status == AppStartupStatus.onboardingRequired) {
            print('onboarding required');
            return path == RoutePath.onboarding ? null : RoutePath.onboarding;
          }

          if (status == AppStartupStatus.unauthenticated) {
            print('unauthenticated → to login');
            if (path == RoutePath.login || path == RoutePath.register)
              return null;
            return RoutePath.login;
          }

          if (status == AppStartupStatus.authenticated) {
            if (!path.startsWith(RoutePath.home) &&
                !path.startsWith(RoutePath.orders) &&
                !path.startsWith(RoutePath.profile)) {
              // If not on any main branch path → go to default home
              return RoutePath.home;
            }
            return null;
          }

          print('fallback to error');
          return RoutePath.error;
        },
        loading: () {
          print('redirect loading → splash');
          return RoutePath.splash;
        },
        error: (err, stack) {
          print('redirect error: $err');
          return RoutePath.error;
        },
      );
    },

    routes: [
      // Startup / Auth routes (no bottom nav)
      GoRoute(path: RoutePath.splash, builder: (_, __) => const SplashScreen()),
      GoRoute(
        path: RoutePath.onboarding,
        builder: (_, __) => const OnboardingScreen(),
      ),
      GoRoute(path: RoutePath.login, builder: (_, __) => const LoginScreen()),
      GoRoute(
        path: RoutePath.register,
        builder: (_, __) => const RegisterScreen(),
      ),

      // Main app with persistent bottom nav (Shell)
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return BottomNavShell(navigationShell: navigationShell);
        },
        branches: [
          // Branch 0: Home tab
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePath.home,
                builder: (context, state) => const HomeScreen(),
                routes: [
                  // Nested example: product detail stays in home tab
                  GoRoute(
                    path: RoutePath.productDetail,
                    builder: (context, state) {
                      return const ProductDetailScreen(); // create this
                    },
                  ),
                ],
              ),
            ],
          ),

          // Branch 1: Orders tab
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePath.orders,
                builder: (context, state) => const OrdersScreen(), // create
                routes: [
                  GoRoute(
                    path: RoutePath.orderDetail,
                    builder: (context, state) {
                      return const OrderDetailScreen(); // create
                    },
                  ),
                ],
              ),
            ],
          ),

          // Branch 2: Profile tab
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePath.profile,
                builder: (context, state) => const ProfileScreen(), // create
              ),
            ],
          ),
        ],
      ),

      // Error / others
      GoRoute(
        path: RoutePath.error,
        builder: (context, state) => Scaffold(
          body: Center(child: Text('Error: ${state.error ?? "Unknown"}')),
        ),
      ),
    ],
  );
}
