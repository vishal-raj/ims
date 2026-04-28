import 'package:flutter/material.dart';
import 'package:i_m_s/models/product.dart';
import 'package:i_m_s/routes/route_path.dart';
import 'package:i_m_s/views/add_edit_product_screen.dart';
import 'package:i_m_s/views/dashboard_screen.dart';
import 'package:i_m_s/views/home_screen.dart';
import 'package:i_m_s/views/product_list/product_list_screen.dart';
import 'package:i_m_s/views/splash_screen.dart';
import 'package:i_m_s/views/stock_screen.dart';

class RouteGenerator {
  static Route<dynamic>? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutePath.splashScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const SplashScreen(),
        );

      case RoutePath.homeScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const HomeScreen(),
        );

      case RoutePath.dashboardScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const DashboardScreen(),
        );

      case RoutePath.productListScreen:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const ProductListScreen(),
        );

      case RoutePath.addEditProductScreen:
        final product = settings.arguments as Product?;
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => AddEditProductScreen(product: product),
        );

      case RoutePath.stockScreen:
        final product = settings.arguments as Product;
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => StockScreen(product: product),
        );

      default:
        return _errorRoute(settings.name);
    }
  }

  static Route<dynamic> _errorRoute(String? route) {
    return MaterialPageRoute(
      builder: (_) =>
          Scaffold(body: Center(child: Text('No route defined for $route'))),
    );
  }
}
