import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:medimed/presentation/pages/home_screen.dart';
import 'package:medimed/presentation/pages/main_screen.dart';
import 'package:medimed/presentation/pages/practice_screen.dart';
import 'package:sidebarx/sidebarx.dart' show SidebarXController;

final shellNavigatorKey = GlobalKey<NavigatorState>();

/// Router configuration for the MediMed application.
/// This router uses the GoRouter package to define routes and navigation behavior.

final router = GoRouter(
  initialLocation: '/',
  routes: <RouteBase>[
    ShellRoute(
      navigatorKey: shellNavigatorKey,
      builder: (context, state, child) {
        /// Default route is home page.
        int selectedIndex = 0;
        if (state.fullPath == '/') {
          selectedIndex = 0;
        }
        return MainScreen(
          selectedIndex: selectedIndex,
          scaffoldKey: GlobalKey<ScaffoldState>(),
          sidebarController: SidebarXController(
            selectedIndex: selectedIndex,
            extended: true,
          ),
          onDestinationSelected: (index) {
            switch (index) {
              case 0:
                context.go('/');
                break;
              // Add more cases for other destinations if needed
              default:
                context.go('/');
            }
          },
          child: child,
        );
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
      ],
    ),
  ],
);
