class RoutePath {
  // Auth / startup
  static const String splash = '/splash';
  static const String onboarding = '/onboarding';
  static const String login = '/login';
  static const String register = '/register';

  // Main app shell (bottom nav)
  static const String home = '/home'; // default tab
  static const String orders = '/orders';
  static const String profile = '/profile';

  // Sub-routes examples (nested under tabs)
  static const String productDetail = 'product/:id'; // e.g. /home/product/123
  static const String orderDetail = 'order/:id'; // e.g. /orders/order/456

  // Others
  static const String error = '/error';
  static const String forceUpdate = '/update';
  static const String bottomNav = '/bottom-nav';
}
