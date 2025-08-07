import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medimed/data/models/quizz_config.dart' show QuizzConfig;
import 'package:medimed/presentation/pages/exam_screen.dart';
import 'package:medimed/presentation/pages/home_screen.dart';
import 'package:medimed/presentation/pages/main_screen.dart';
import 'package:medimed/presentation/pages/practice_screen.dart';
import 'package:medimed/presentation/pages/quizz_screen.dart';

final shellNavigatorKey = GlobalKey<NavigatorState>();

/// Router configuration for the MediMed application.
/// This router uses the GoRouter package to define routes and navigation behavior.

final router = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    ShellRoute(
      navigatorKey: shellNavigatorKey,
      builder: (context, state, child) {
        return MainScreen(child: child);
      },

      /// Main routes of the application.
      ///
      routes: <RouteBase>[
        GoRoute(
          path: '/',
          builder: (context, state) {
            return const HomeScreen();
          },
        ),
        GoRoute(
          path: '/practice',
          builder: (context, state) {
            return const PracticeScreen();
          },
        ),
        GoRoute(
          path: '/exam',
          builder: (context, state) {
            return const ExamScreen();
          },
        ),
        GoRoute(
          path: '/quizz',
          builder: (context, state) {
            final config = state.extra as QuizzConfig;
            return QuizzScreen(config: config);
          },
        ),
      ],
    ),
  ],
);
