import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../presentation/providers/detail_provider.dart';
import '../presentation/providers/home_provider.dart';
import '../presentation/screens/app_shell.dart';
import '../presentation/screens/cart_screen.dart';
import '../presentation/screens/detail_screen.dart';
import '../presentation/screens/favorite_screen.dart';
import '../presentation/screens/home_screen.dart';
import '../presentation/screens/notifications_screen.dart';
import '../presentation/screens/onboarding_screen.dart';

class AppRouter {
  static const onboarding = '/onboarding';
  static const home = '/home';
  static const favorite = '/favorite';
  static const cart = '/cart';
  static const notifications = '/notifications';
  static const detail = '/detail/:id';

  static const onboardingName = 'onboarding';
  static const homeName = 'home';
  static const favoriteName = 'favorite';
  static const cartName = 'cart';
  static const notificationsName = 'notifications';
  static const detailName = 'detail';

  static final router = GoRouter(
    initialLocation: onboarding,
    routes: [
      GoRoute(
        path: onboarding,
        name: onboardingName,
        builder: (context, state) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            AppShell(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: home,
                name: homeName,
                builder: (context, state) => ChangeNotifierProvider(
                  create: (_) => HomeProvider(),
                  child: const HomeScreen(),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: favorite,
                name: favoriteName,
                builder: (context, state) => const FavoriteScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: cart,
                name: cartName,
                builder: (context, state) => const CartScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: notifications,
                name: notificationsName,
                builder: (context, state) => const NotificationsScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: detail,
        name: detailName,
        builder: (context, state) => ChangeNotifierProvider(
          create: (_) => DetailProvider(),
          child: DetailScreen(productId: state.pathParameters['id'] ?? ''),
        ),
      ),
    ],
  );
}
