import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/auth/presentation/providers/auth_controller.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/booking/presentation/screens/reservation_screen.dart';
import '../../features/booking/presentation/screens/my_bookings_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/messages/presentation/screens/messages_screen.dart';
import '../../features/teachers/presentation/screens/teacher_detail_screen.dart';
import '../../features/teachers/presentation/screens/teachers_list_screen.dart';
import '../../features/dashboard/presentation/screens/student_dashboard_screen.dart';
import '../../features/dashboard/presentation/screens/teacher_dashboard_screen.dart';
import '../auth/pending_auth_action.dart';

part 'app_router.g.dart';

@riverpod
GoRouter goRouter(GoRouterRef ref) {
  final authState = ref.watch(authControllerProvider);
  final pendingAction = ref.watch(pendingAuthActionProvider);

  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    redirect: (context, state) {
      final isLoggedIn = authState.value != null;
      final location = state.matchedLocation;
      final isLogin = location == '/login';
      final isRegister = location == '/register';

      // Routes protégées : /bookings, /book/:id
      final isProtectedBooking = location.startsWith('/book/');
      final isBookingsList = location == '/bookings';

      if (!isLoggedIn && (isProtectedBooking || isBookingsList)) {
        // Rediriger vers la page enseignant si /book/:id, sinon vers /teachers
        if (isProtectedBooking) {
          final teacherId = state.pathParameters['teacherId'];
          if (teacherId != null) return '/teachers/$teacherId';
        }
        return '/teachers';
      }

      // Après login/register : ne jamais renvoyer vers Home, aller vers action en attente ou /teachers
      if (isLoggedIn && (isLogin || isRegister)) {
        if (pendingAction != null && pendingAction.type == PendingActionType.book) {
          ref.read(pendingAuthActionProvider.notifier).clear();
          return pendingAction.bookingPath;
        }
        return '/teachers';
      }

      return null;
    },
    routes: [
      GoRoute(
        path: '/',
        builder: (_, __) => const HomeScreen(),
      ),
      GoRoute(
        path: '/login',
        builder: (_, __) => const LoginScreen(),
      ),
      GoRoute(
        path: '/register',
        builder: (_, __) => const RegisterScreen(),
      ),
      GoRoute(
        path: '/teachers',
        builder: (_, __) => const TeachersListScreen(),
      ),
      GoRoute(
        path: '/teachers/:teacherId',
        builder: (context, state) {
          final teacherId = state.pathParameters['teacherId']!;
          return TeacherDetailScreen(teacherId: teacherId);
        },
      ),
      GoRoute(
        path: '/book/:teacherId',
        builder: (context, state) {
          final teacherId = state.pathParameters['teacherId']!;
          final initialDate = state.uri.queryParameters['date'] != null
              ? DateTime.tryParse(state.uri.queryParameters['date']!)
              : null;
          return ReservationScreen(
            teacherId: teacherId,
            initialDate: initialDate,
          );
        },
      ),
      GoRoute(
        path: '/bookings',
        builder: (_, __) => const MyBookingsScreen(),
      ),
      GoRoute(
        path: '/messages',
        builder: (_, __) => const MessagesScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (_, __) => const StudentDashboardScreen(),
      ),
      GoRoute(
        path: '/teacher/dashboard',
        builder: (_, __) => const TeacherDashboardScreen(),
      ),
    ],
  );
}
