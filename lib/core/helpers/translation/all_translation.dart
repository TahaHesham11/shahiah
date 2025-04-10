import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../local/user_preferences/user_preferences_helper.dart';
import 'main_app_bloc.dart';

const List<String> _supportedLanguages = ['en', 'ar'];

class GlobalTranslations {
  Locale? _locale;
  Map<dynamic, dynamic>? _localizedValues;
  VoidCallback? _onLocaleChangedCallback;

  Iterable<Locale> supportedLocales() => _supportedLanguages.map<Locale>((lang) => Locale(lang, ''));

  String text(String key) {
    if ((_localizedValues == null || _localizedValues![key] == null)) {
      // if (!kDebugMode) {
      //   return '** $key not found';
      // } else {
      return key;
      // }
    } else {
      return _localizedValues![key];
    }
  }

  get currentLanguage => _locale == null ? 'ar' : _locale!.languageCode;

  get locale => _locale;

  Future<void> init([String? language]) async {
    if (_locale == null) {
      await setNewLanguage(language, false);
    }
    return;
  }

  getPreferredLanguage() async => UserPreferencesHelper().getLang() ?? 'ar';

  setPreferredLanguage(String value) async => UserPreferencesHelper().saveLang(value);

  Future<void> setNewLanguage([String? newLanguage, bool saveInPrefs = true, BuildContext? context]) async {
    String language = newLanguage ?? currentLanguage;
    if (saveInPrefs) {
      await setPreferredLanguage(language);
      mainAppBloc.updateLang(language);
    }
    if (language == '') {
      language = 'ar';
    }
    _locale = Locale(language, '');
    String jsonContent = await rootBundle.loadString('assets/langs/${_locale!.languageCode}.json');
    _localizedValues = json.decode(jsonContent);

    if (_onLocaleChangedCallback != null) {
      _onLocaleChangedCallback!();
    }

    return;
  }

  set onLocaleChangedCallback(VoidCallback callback) {
    _onLocaleChangedCallback = callback;
  }

  static final GlobalTranslations _translations = GlobalTranslations._internal();

  factory GlobalTranslations() {
    return _translations;
  }

  GlobalTranslations._internal();
}

GlobalTranslations allTranslations = GlobalTranslations();

extension Translatoin on String {
  String get tr => allTranslations.text(this);
}

extension AppLocal on BuildContext {
  // String get lang => allTranslations.currentLanguage;
  Locale get locale => allTranslations.locale!;
  String get languageCode => allTranslations.locale!.languageCode;

  // delegates
  List<LocalizationsDelegate<dynamic>> get localizationsDelegates => [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ];
}

Future<void> changeLanguage(lang) async {
  log('ChangeLang===>$lang');
  allTranslations.setNewLanguage(lang, true);
  allTranslations.setPreferredLanguage(lang);
}
