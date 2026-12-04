import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The resident's language. Hebrew until they pick another, and remembered on
/// this device only.
class AppLanguage extends ValueNotifier<Locale> {
  AppLanguage([super.value = const Locale('he')]);

  static const _key = 'language.code';
  static const supported = [Locale('he'), Locale('en')];

  /// Reads the saved choice. Failures keep Hebrew.
  Future<void> load() async {
    try {
      final saved = await SharedPreferencesAsync().getString(_key);
      value = supported.firstWhere(
        (l) => l.languageCode == saved,
        orElse: () => const Locale('he'),
      );
    } catch (_) {}
  }

  Future<void> choose(Locale locale) async {
    value = locale;
    try {
      await SharedPreferencesAsync().setString(_key, locale.languageCode);
    } catch (_) {}
  }
}

final appLanguage = AppLanguage();
