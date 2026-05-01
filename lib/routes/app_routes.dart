import 'package:flutter/material.dart';
import '../presentation/screens/splash_screen.dart';
import '../presentation/screens/home_screen.dart';
import '../presentation/screens/converter_screen.dart';

class AppRoutes {
  static Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/converter':
        final args = settings.arguments as Map;
        return MaterialPageRoute(
          builder: (_) => ConverterScreen(
            title: args['title'],
            fromBase: args['from'],
            toBase: args['to'],
          ),
        );

      default:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
    }
  }
}