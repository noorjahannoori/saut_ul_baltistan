import 'package:flutter/material.dart';
import 'package:saut_ul_baltistan/core/splesh_screen.dart';
import 'package:saut_ul_baltistan/screen/ui.dart';

class AppRoutes {
  static const splash = '/';
  static const home = '/home';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case home:
        return MaterialPageRoute(builder: (_) => const IslamicPostScreen());

      default:
        return MaterialPageRoute(
          builder: (_) =>
              const Scaffold(body: Center(child: Text("No Route Found"))),
        );
    }
  }
}
