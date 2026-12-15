import 'package:go_router/go_router.dart';

import 'pages/sign_up_page.dart';
import 'pages/home_tabs.dart';
import 'pages/course_detail_page.dart';

final GoRouter router = GoRouter(
  initialLocation: '/signup',
  routes: [
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignUpPage(),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) {
        final studentName = state.extra as String? ?? 'Student';

        return HomeTabs(studentName: studentName);
      },
      routes: [
        GoRoute(
          path: 'courses/:id',
          builder: (context, state) {
            return CourseDetailPage(
              id: state.pathParameters['id']!,
            );
          },
        ),
      ],
    ),
  ],
);