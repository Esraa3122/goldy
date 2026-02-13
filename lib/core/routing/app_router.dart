import 'package:flutter/material.dart';
import 'package:goldy/core/constants/app_strings.dart';
import 'package:goldy/core/presentation/home_screen.dart';
import 'package:goldy/core/routing/routes.dart';
import 'package:goldy/features/gold/presentation/screens/gold_screen.dart';
import 'package:goldy/features/sliver/presentation/screens/sliver_screen.dart';

class AppRouter {
  Route generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.homeScreen:
        return MaterialPageRoute(builder: (context) => HomeScreen());
      case AppRoutes.goldScreen:
        return MaterialPageRoute(builder: (context) => GoldScreen());
      case AppRoutes.sliverScreen:
        return MaterialPageRoute(builder: (context) => SliverScreen());
      default:
        return MaterialPageRoute(
          builder: (context) => Scaffold(
            body: Center(
              child: Text('${AppStrings.routeNotFound} ${settings.name}'),
            ),
          ),
        );
    }
  }
}
