import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../view/splash_screen.dart';
import '../view/onboarding_screen.dart';
import '../view/login_screen.dart';
import '../view/signup_screen.dart';
import '../view/verification_screen.dart';
import '../view/home_screen.dart';
import '../view/profile_screen.dart';
import '../view/internships_screen.dart';
import '../view/internship_detail_screen.dart';
import '../view/skills_screen.dart';
import '../view/notifications_screen.dart';
import '../view/privacy_screen.dart';
import '../viewmodel/auth_provider.dart';
import '../components/navigation/bottom_nav_bar.dart';
import '../viewmodel/screen_state_provider.dart';
import '../viewmodel/notification_provider.dart';
import '../viewmodel/internship_provider.dart';

// Stable Router Notifier to prevent "App Restarting" bug and handle redirects
class RouterNotifier extends ChangeNotifier {
  final Ref _ref;
  RouterNotifier(this._ref) {
    _ref.listen(authProvider, (_, __) => notifyListeners());
  }

  String? redirect(BuildContext context, GoRouterState state) {
    final auth = _ref.read(authProvider);
    final path = state.matchedLocation;

    // 1. Wait for auth initialization
    if (!auth.isInitialized) return '/splash';

    // 2. Handle Splash logic
    if (path == '/splash') {
      return auth.isAuthenticated ? '/home' : '/onboarding';
    }

    // 3. Handle verification flow
    if (auth.isVerifying && path != '/verify') return '/verify';

    // 4. Protect private routes
    final bool isGuestRoute = ['/login', '/signup', '/onboarding', '/verify'].contains(path);
    if (!auth.isAuthenticated && !isGuestRoute) {
      return '/login';
    }

    // 5. Prevent logged-in users from seeing login/signup
    if (auth.isAuthenticated && isGuestRoute) {
      return '/home';
    }

    return null;
  }
}

final routerNotifierProvider = Provider((ref) => RouterNotifier(ref));

final appRouterProvider = Provider<GoRouter>((ref) {
  final notifier = ref.watch(routerNotifierProvider);
  return GoRouter(
    initialLocation: '/splash',
    refreshListenable: notifier,
    redirect: notifier.redirect,
    routes: [
      GoRoute(path: '/splash', builder: (c, s) => const SplashScreen()),
      GoRoute(path: '/onboarding', builder: (c, s) => const OnboardingScreen()),
      GoRoute(path: '/login', builder: (c, s) => const LoginScreen()),
      GoRoute(path: '/signup', builder: (c, s) => const SignUpScreen()),
      GoRoute(path: '/verify', builder: (c, s) => const VerificationScreen()),
      
      // Fixed: Added Internship Detail Route
      GoRoute(
        path: '/internship/:id',
        builder: (context, state) {
          final id = state.pathParameters['id']!;
          return FutureBuilder(
            future: ref.read(internshipServiceProvider).getById(id),
            builder: (ctx, snap) {
              if (snap.hasData && snap.data != null) {
                return InternshipDetailScreen(internship: snap.data!);
              }
              return const Scaffold(body: Center(child: CircularProgressIndicator()));
            },
          );
        },
      ),

      ShellRoute(
        builder: (c, s, child) => MainApp(child: child),
        routes: [
          GoRoute(path: '/home', builder: (c, s) => const HomeScreen()),
          GoRoute(path: '/profile', builder: (c, s) => const ProfileScreen()),
          GoRoute(path: '/internships', builder: (c, s) => const InternshipsScreen()),
          GoRoute(path: '/notifications', builder: (c, s) => const NotificationsScreen()),
          
          // Fixed: Added Skills and Privacy routes
          GoRoute(path: '/skills', builder: (c, s) => const SkillsScreen()),
          GoRoute(path: '/privacy', builder: (c, s) => const PrivacyScreen()),
        ],
      ),
    ],
  );
});

class MainApp extends ConsumerWidget {
  final Widget child;
  const MainApp({super.key, required this.child});
  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
    body: child,
    bottomNavigationBar: BottomNavBar(
      currentScreen: ref.watch(currentScreenProvider),
      unreadCount: ref.watch(unreadCountProvider),
      onScreenChanged: (s) => ref.read(currentScreenProvider.notifier).state = s,
    ),
  );
}
