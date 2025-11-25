import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/account/presentation/pages/account_screen.dart';
import '../../features/ipo/presentation/pages/ipo_screen.dart';
import '../../features/portfolio/presentation/pages/holdings_screen.dart';
import '../../features/stock_market/presentation/pages/dashboard_screen.dart';
import '../../features/stock_market/presentation/pages/stock_detail_screen.dart';
import '../../features/auth/presentation/pages/splash_screen.dart';
import '../../features/auth/presentation/pages/login_screen.dart';
import '../../features/auth/presentation/pages/register_screen.dart';
import '../presentation/main_screen.dart';
import '../../features/account/domain/entities/user_profile.dart';
import '../../features/account/presentation/pages/bank_details_screen.dart';
import '../../features/account/presentation/pages/language_screen.dart';
import '../../features/account/presentation/pages/profile_screen.dart';
import '../../features/account/presentation/pages/security_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/',
  routes: [
    GoRoute(path: '/', builder: (context, state) => const SplashScreen()),
    GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return MainScreen(navigationShell: navigationShell);
      },
      branches: [
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/dashboard',
              builder: (context, state) => const DashboardScreen(),
              routes: [
                GoRoute(
                  path: 'stock/:symbol',
                  builder: (context, state) {
                    final symbol = state.pathParameters['symbol']!;
                    return StockDetailScreen(symbol: symbol);
                  },
                ),
              ],
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/holdings',
              builder: (context, state) => const HoldingsScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/ipos',
              builder: (context, state) => const IpoScreen(),
            ),
          ],
        ),
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/account',
              builder: (context, state) => const AccountScreen(),
              routes: [
                GoRoute(
                  path: 'profile',
                  builder: (context, state) {
                    final profile = state.extra as UserProfile;
                    return ProfileScreen(profile: profile);
                  },
                ),
                GoRoute(
                  path: 'bank',
                  builder: (context, state) => const BankDetailsScreen(),
                ),
                GoRoute(
                  path: 'security',
                  builder: (context, state) => const SecurityScreen(),
                ),
                GoRoute(
                  path: 'language',
                  builder: (context, state) => const LanguageScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ],
);
