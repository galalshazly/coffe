import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../views/onboarding_view.dart';
import '../views/home_view.dart';
import '../views/product_details_view.dart';
import '../views/cart_view.dart';
import '../views/checkout_view.dart';
import '../views/orders_view.dart';
import '../views/tracking_view.dart';
import '../views/profile_view.dart';
import '../views/wallet_view.dart';
import '../views/coupons_view.dart';

final _rootNavigatorKey = GlobalKey<NavigatorState>();
final _shellNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'shell');

final appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/onboarding',
  routes: [
    GoRoute(path: '/onboarding', builder: (_, __) => const OnboardingView()),
    ShellRoute(
      navigatorKey: _shellNavigatorKey,
      builder: (context, state, child) => _NavShell(child: child),
      routes: [
        GoRoute(path: '/', builder: (_, __) => const HomeView()),
        GoRoute(path: '/orders', builder: (_, __) => const OrdersView()),
        GoRoute(path: '/profile', builder: (_, __) => const ProfileView()),
        GoRoute(path: '/wallet', builder: (_, __) => const WalletView()),
        GoRoute(path: '/coupons', builder: (_, __) => const CouponsView()),
      ],
    ),
    GoRoute(path: '/product/:id', builder: (ctx, st) {
      final id = st.pathParameters['id']!;
      return ProductDetailsView(productId: id);
    }),
    GoRoute(path: '/cart', builder: (_, __) => const CartView()),
    GoRoute(path: '/checkout', builder: (_, __) => const CheckoutView()),
    GoRoute(path: '/track/:orderId', builder: (ctx, st) {
      final oid = st.pathParameters['orderId']!;
      return TrackingView(orderId: oid);
    }),
  ],
);

class _NavShell extends StatelessWidget {
  final Widget child;
  const _NavShell({required this.child});

  int _routeToIndex(String location) {
    if (location.startsWith('/orders')) return 1;
    if (location.startsWith('/profile')) return 2;
    return 0;
  }

  String _indexToRoute(int i) {
    switch (i) {
      case 1: return '/orders';
      case 2: return '/profile';
      default: return '/';
    }
  }

  @override
  Widget build(BuildContext context) {
    final location = GoRouterState.of(context).uri.toString();
    final idx = _routeToIndex(location);
    return Scaffold(
      body: child,
      bottomNavigationBar: NavigationBar(
        selectedIndex: idx,
        onDestinationSelected: (i) => context.go(_indexToRoute(i)),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.local_cafe_outlined), label: 'القائمة'),
          NavigationDestination(icon: Icon(Icons.receipt_long_outlined), label: 'طلباتي'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'حسابي'),
        ],
      ),
    );
  }
}