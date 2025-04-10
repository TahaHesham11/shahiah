import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shahiah/translation/all_translation.dart';

import 'app.dart';
import 'core/auth_token.dart';
import 'core/bloc_observer.dart';
import 'core/di/di.dart';
import 'core/notification/firebase_messaging.dart';
import 'core/notification/local_notifications.dart';
import 'features/data/date_source/local/cache_helper.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await allTranslations.init(allTranslations.currentLanguage);
  await init();
  await CacheHelper.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  AuthToken.token = CacheHelper.getData(key: 'token');
  Bloc.observer = MyBlocObserver();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  await listenAppFirebaseMessaging();
  runApp(const MyApp());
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
