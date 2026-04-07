import 'package:calculater/view/screens/calculater.dart';
import 'package:flutter/material.dart';

import '../view/screens/un_known_route.dart';

class RoutesManager {
  RoutesManager._();

  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    Widget page;
    if (settings.name == RoutesName.calculater.name) {
      page = Caluclater();
    } else {
      page = UnKnownRoute();
    }
    return MaterialPageRoute(builder: (context) => page, settings: settings);
  }
}

enum RoutesName {
  calculater("/");

  final String name;

  const RoutesName(this.name);
}
