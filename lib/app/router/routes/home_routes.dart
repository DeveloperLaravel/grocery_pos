part of '../app_route.dart';

StatefulShellBranch _branchHome() => StatefulShellBranch(
      routes: [
        GoRoute(
          path: '/home',
          name: AppRoutes.home,
          builder: (context, state) => const LaunchPage(LaunchScreen.home, dashboard: HomePage()),
        ),
      ],
    );
