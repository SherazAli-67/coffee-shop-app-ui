import 'package:go_router/go_router.dart';

import '../presentation/screens/detail_screen.dart';
import '../presentation/screens/home_screen.dart';
import '../presentation/screens/onboarding_screen.dart';

class AppRouter {
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const detail = '/detail/:id';

  static const onboardingName = 'onboarding';
  static const homeName = 'home';
  static const detailName = 'detail';

  static final router = GoRouter(
    initialLocation: onboarding,
    routes: [
      GoRoute(
        path: onboarding,
        name: onboardingName,
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: home,
        name: homeName,
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: detail,
        name: detailName,
        builder: (context, state) =>
            DetailScreen(productId: state.pathParameters['id'] ?? ''),
      ),
    ],
  );
}
