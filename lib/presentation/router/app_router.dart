import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../pages/auth/login_page.dart';
import '../pages/auth/profile_page.dart';
import '../pages/auth/register_page.dart';
import '../pages/home/home_page.dart';
import '../pages/task/task_list_page.dart';
import '../pages/task/task_form_page.dart';
import '../pages/task/task_detail_page.dart';
import '../pages/project/project_list_page.dart';
import '../pages/report/report_page.dart';
import '../pages/dashboard/manager_dashboard_page.dart';
import '../providers/auth/auth_providers.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final authState = ref.watch(currentUserProvider);

  return GoRouter(
    initialLocation: '/tasks',
    redirect: (context, state) {
      final isLoggedIn = authState.valueOrNull != null;
      final isLoading = authState.isLoading;
      final isAuthRoute = state.matchedLocation == '/login' ||
          state.matchedLocation == '/register';
      final isDashboard =
          state.matchedLocation.startsWith('/dashboard');

      if (isLoading) return null;
      if (isDashboard) return null;
      if (!isLoggedIn && !isAuthRoute) return '/login';
      if (isLoggedIn && isAuthRoute) return '/tasks';
      return null;
    },
    routes: [
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: '/register',
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: '/profile',
        builder: (context, state) => const ProfilePage(),
      ),
      ShellRoute(
        builder: (context, state, child) => HomePage(child: child),
        routes: [
          GoRoute(
            path: '/tasks',
            builder: (context, state) => const TaskListPage(),
            routes: [
              GoRoute(
                path: 'new',
                builder: (context, state) => const TaskFormPage(),
              ),
              GoRoute(
                path: ':taskId',
                builder: (context, state) =>
                    TaskDetailPage(taskId: state.pathParameters['taskId']!),
                routes: [
                  GoRoute(
                    path: 'edit',
                    builder: (context, state) => TaskFormPage(
                      taskId: state.pathParameters['taskId'],
                    ),
                  ),
                ],
              ),
            ],
          ),
          GoRoute(
            path: '/projects',
            builder: (context, state) => const ProjectListPage(),
          ),
          GoRoute(
            path: '/reports',
            builder: (context, state) => const ReportPage(),
          ),
        ],
      ),
      GoRoute(
        path: '/dashboard/:token',
        builder: (context, state) => ManagerDashboardPage(
          token: state.pathParameters['token']!,
        ),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(child: Text('ページが見つかりません: ${state.error}')),
    ),
  );
});
