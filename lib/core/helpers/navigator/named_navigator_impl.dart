import 'package:flutter/material.dart';

class NamedNavigatorImpl {
  static final GlobalKey<NavigatorState> navigatorState = GlobalKey<NavigatorState>();
  static final BuildContext context = navigatorState.currentContext!;

  static void pop({dynamic result}) {
    if (navigatorState.currentState!.canPop()) navigatorState.currentState!.pop(result);
  }

  static Future push(Widget screen, {bool replace = false, bool clean = false}) {
    if (clean) {
      return navigatorState.currentState!.pushAndRemoveUntil(_materialRoute(screen), (_) => false);
    } else if (replace) {
      return navigatorState.currentState!.pushReplacement(_materialRoute(screen));
    } else {
      return navigatorState.currentState!.push(_materialRoute(screen));
    }
  }

  ///
  static Future<dynamic> pushReplacement(Widget page) {
    return navigatorState.currentState!.pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => page),
      (Route<dynamic> route) => false,
    );
  }

  ///
  static MaterialPageRoute<Object?> _materialRoute(Widget screen) => MaterialPageRoute(builder: (context) => screen);
}
