import 'package:flutter_mvvm/core/routes/app_routes.dart';
import 'package:flutter_mvvm/features/home/view/home_page.dart';
import 'package:flutter_mvvm/features/splash/view/splash_page.dart';
import 'package:flutter_mvvm/main.dart';
import 'package:go_router/go_router.dart';

final router = GoRouter(
  initialLocation: AppRoutes.splash,
  routes: [
    GoRoute(
      path: AppRoutes.splash,
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: AppRoutes.home,
      builder: (context, state) => const HomePage(),
    ),
  ],
);
