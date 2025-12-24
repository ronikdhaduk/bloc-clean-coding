import 'package:bloc_clean_coding/config/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:bloc_clean_coding/views/view.dart';

class Routes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.splashScreen:
        return MaterialPageRoute(builder: (context) => const SplashScreen(),);
        case RoutesName.loginScreen:
        return MaterialPageRoute(builder: (context) =>  LoginScreen(),);
        case RoutesName.homeScreen:
        return MaterialPageRoute(builder: (context) =>  HomeScreen(),);
      default:
        return MaterialPageRoute(
          builder: (context) {
            return const Scaffold(
              body: Center(
                child: Text("No routes generated"),
              ),
            );
          },
        );
    }
  }
}
