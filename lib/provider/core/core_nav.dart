import 'package:flutter/material.dart';

class CoreNav {
  static GlobalKey<NavigatorState> navigateKey = GlobalKey<NavigatorState>();
  static final BuildContext context = navigateKey.currentState!.context;

  /// Navigate to a new route and let the old route
  static Future<dynamic> push(Widget page) {
    return navigateKey.currentState!
        .push(MaterialPageRoute(builder: (context) => page));
  }

  /// Navigate to a new route and finishing the old route
  static Future<dynamic> pushReplacement(Widget page) {
    return navigateKey.currentState!.pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => page),
      (Route<dynamic> route) => false,
    );
  }

  static Future<dynamic> pushReplacementX(
    Widget page,
  ) {
    return navigateKey.currentState!.pushAndRemoveUntil<void>(
      MaterialPageRoute<void>(builder: (BuildContext context) => page),
      ModalRoute.withName('/'),
    );
  }

  /// GO back method
  static void pop() {
    if (navigateKey.currentState!.canPop()) {
      navigateKey.currentState!.pop(context);
    }
  }

  /// Restart the app
  static Future<dynamic> restart() =>
      navigateKey.currentState!.pushNamedAndRemoveUntil('/', (_) => false);
}
