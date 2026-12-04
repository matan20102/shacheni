import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'app_localizations.dart';
import 'app_localizations_he.dart';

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

final _hebrew = AppLocalizationsHe();

extension AppText on BuildContext {
  /// The app's text in the current language. Hebrew when the widget is shown
  /// without the app around it, as in previews and widget tests.
  AppLocalizations get l10n =>
      Localizations.of<AppLocalizations>(this, AppLocalizations) ?? _hebrew;
}
