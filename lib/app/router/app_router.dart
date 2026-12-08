import 'package:go_router/go_router.dart';
import 'package:notice_101/features/notices/presentation/screens/notice_screen.dart';


final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const NoticesScreen(),
    ),
  ],
);
