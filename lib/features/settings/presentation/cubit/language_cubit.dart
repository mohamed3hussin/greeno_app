import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

class LanguageCubit extends Cubit<Locale> {
  LanguageCubit() : super(_getInitialLocale());

  static const String _languageKey = 'language';

  static Locale _getInitialLocale() {
    final box = Hive.box('settingsBox');

    final language = box.get(_languageKey);

    if (language == 'ar') {
      return const Locale('ar');
    }

    return const Locale('en');
  }

  Future<void> changeLanguage(String languageCode) async {
    final box = Hive.box('settingsBox');

    await box.put(_languageKey, languageCode);

    emit(Locale(languageCode));
  }
}