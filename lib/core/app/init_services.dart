import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/helpers/di/di.dart';
import '../../core/helpers/notification/firebase_messaging.dart';
import '../../core/helpers/notification/local_notifications.dart';
import '../../firebase_options.dart';
import '../consts/bloc_observer.dart';
import '../helpers/translation/all_translation.dart';

Future<void> initServices() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await init();
  await allTranslations.init(allTranslations.currentLanguage);

  await listenAppFirebaseMessaging();
  Bloc.observer = BlocObserverService();
}

Future<void> listenAppFirebaseMessaging() async {
  final LocalNotificationService lns = di<LocalNotificationService>();
  await lns.initialize();
  AppFirebaseMessaging.setForegroundNotificationPresentationOptions();
  AppFirebaseMessaging.onMessage(lns);
  AppFirebaseMessaging.getInitialMessage(lns);
  AppFirebaseMessaging.onMessageOpenedApp(lns);
  AppFirebaseMessaging.getToken();
  AppFirebaseMessaging.onTokenRefresh();
}
