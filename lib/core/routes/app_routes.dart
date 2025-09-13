import 'package:flutter/material.dart';
import 'package:news_app/core/routes/page_routes_name.dart';
import 'package:news_app/modules/home/pages/home_view.dart';
import 'package:news_app/modules/splash/splash_view.dart';

abstract class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case PageRoutesName.initial:
        return MaterialPageRoute(
          builder: (_) => SplashView(),
          settings: settings,
        );
      case PageRoutesName.home:
        return MaterialPageRoute(
          builder: (_) => HomeView(),
          settings: settings,
        );
      default:
        return MaterialPageRoute(
          builder: (_) => SplashView(),
          settings: settings,
        );
    }
  }
}
