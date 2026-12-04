import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../app/language.dart';
import 'app_localizations.dart';

export 'app_localizations.dart';

/// The languages the app is offered in. Add a language here only once every
/// screen reads its text from the arb files; until then a second language
/// would show a mix of translated and Hebrew text.
const appLocales = [Locale('he')];

/// Delegates for MaterialApp: the app's own text, then Flutter's.
const appLocalizationsDelegates = <LocalizationsDelegate<dynamic>>[
  AppLocalizations.delegate,
  ...GlobalMaterialLocalizations.delegates,
];

AppLocalizations? _cached;

/// The app's text in the chosen language, for code that has no BuildContext:
/// repositories, error messages and plain helper functions. Widgets use
/// `context.l10n`, so they are rebuilt when the language changes.
AppLocalizations get tr {
  final locale = appLanguage.value;
  final cached = _cached;
  if (cached != null && cached.localeName == locale.languageCode) return cached;
  return _cached = lookupAppLocalizations(locale);
}

extension AppText on BuildContext {
  /// The app's text in the current language. Without the app around the
  /// widget, as in previews and widget tests, the chosen language (Hebrew).
  AppLocalizations get l10n =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ?? tr;
}
