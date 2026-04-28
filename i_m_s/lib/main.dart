import 'package:flutter/material.dart';
import 'package:i_m_s/providers/product_provider.dart';
import 'package:i_m_s/routes/route_generator.dart';
import 'package:i_m_s/routes/route_path.dart';
import 'package:i_m_s/views/splash_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ProductProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Inventory Management System',
        theme: ThemeData(useMaterial3: true),
        home: SplashScreen(),
        onGenerateRoute: RouteGenerator.generateRoute,
        initialRoute: RoutePath.splashScreen,
      ),
    );
  }
}
