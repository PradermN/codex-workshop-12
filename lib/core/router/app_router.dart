import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../constant/app_routes.dart';
import 'router_notifier.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/onboarding/presentation/pages/onboarding_page.dart';

final routerProvider = Provider<GoRouter>((ref) {
  final routerNotifier = ref.watch(routerNotifierProvider);

  return GoRouter(
    initialLocation: AppRoutePaths.splash,
    refreshListenable: routerNotifier,
    routes: [
      GoRoute(
        path: AppRoutePaths.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutePaths.onboarding,
        builder: (context, state) => const OnboardingPage(),
      ),
      GoRoute(
        path: AppRoutePaths.home,
        builder: (context, state) => const HomePage(),
      ),
    ],
    redirect: (context, state) {
      final isSplashComplete = routerNotifier.isSplashComplete;
      final isOnboardingComplete = routerNotifier.isOnboardingComplete;
      final currentLocation = state.matchedLocation;

      // Si on est sur la page splash et que le splash est terminé, rediriger vers onboarding
      if (currentLocation == AppRoutePaths.splash && isSplashComplete) {
        return AppRoutePaths.onboarding;
      }

      // Si on est sur la page onboarding et que l'onboarding est terminé, rediriger vers home
      if (currentLocation == AppRoutePaths.onboarding && isOnboardingComplete) {
        return AppRoutePaths.home;
      }

      // Sinon, ne pas rediriger
      return null;
    },
  );
});
