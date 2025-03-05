import 'dart:developer';

import 'package:rxdart/rxdart.dart';

import 'all_translation.dart';

class MainAppBloc {
  final lang = BehaviorSubject<String>();

  Function(String) get updateLang => lang.sink.add;

  Stream<String> get langStream => lang.stream.asBroadcastStream();

  dispose() {
    lang.close();
  }

  getShared() async {
    // log('SharedHelper.sharedHelper?.readString(CachingKey.LANG)${await SharedHelper.sharedHelper?.readString(CachingKey.LANG)}');
    log('getPreferredLanguage ==> ${await allTranslations.getPreferredLanguage()}');
    // log('await SharedHelper.sharedHelper?.readString(CachingKey.LANG)${await SharedHelper.sharedHelper?.readString(CachingKey.LANG)}');
    String? lang;

    if (await allTranslations.getPreferredLanguage() == null || await allTranslations.getPreferredLanguage() == '') {
      lang = await allTranslations.getPreferredLanguage();
      allTranslations.setNewLanguage('ar');
      updateLang(lang ?? 'ar');
      log('First getShared Lang............. $lang');
    } else {
      lang = await allTranslations.getPreferredLanguage();
      updateLang(lang!);
      allTranslations.setNewLanguage(lang);
      log('Second getShared Lang............. $lang');
    }
    //here we check the theme value if true, it's be dark
    // if(route == null || route == ""){
    //     route = await splashBloC.getRoute();
    // }
    // log('Get Shared LANG >>>>>>>> $lang');
    // updateLang(lang ?? 'ar');
  }
}

MainAppBloc mainAppBloc = MainAppBloc();
