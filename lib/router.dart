
import 'package:go_router/go_router.dart';

import 'screens/signup_page.dart';
import 'screens/home_tabs.dart';
import 'screens/course_detail_page.dart';

final router = GoRouter(
  initialLocation: '/signup',
  routes: [
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignUpPage(),
    ),
    GoRoute(
      path: '/',
      builder: (context, state) => const HomeTabs(),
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
