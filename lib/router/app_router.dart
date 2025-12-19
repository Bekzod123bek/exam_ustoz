import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:exam/screens/auth/landing_screen.dart';
import 'package:exam/screens/auth/splash_screen.dart';
import 'package:exam/screens/home/home_screen.dart';
import 'package:exam/screens/auth/login_screen.dart';
import 'package:exam/screens/search_screen.dart';

import '../model/restaurant_model.dart';
import '../screens/home/detail_screen.dart';

class AppRouter {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/splash':
        return MaterialPageRoute(builder: (context) => Splash());
      case '/landing':
        return MaterialPageRoute(builder: (context) => LandingScreen());
      case '/details':
        final Restaurant restaurant = settings.arguments as Restaurant;
        return MaterialPageRoute(builder: (context) => DetailScreen(restaurant:restaurant));
      case '/signup':
        return MaterialPageRoute(builder: (context) => SignupScreen());
      case '/home':
        return MaterialPageRoute(builder: (context) => HomeScreen());
      case '/search':
        return MaterialPageRoute(builder: (context) => SearchScreen());  
      default:
        return MaterialPageRoute(
          builder:
              (context) =>
                  Scaffold(body: Center(child: Text('Bunday screen yoq'))),
        );
    }
  }
}
