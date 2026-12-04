import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_he.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('he'),
  ];

  /// Bottom navigation: the resident's personal area
  ///
  /// In he, this message translates to:
  /// **'הבית שלי'**
  String get tabHome;

  /// Bottom navigation: the building's message board
  ///
  /// In he, this message translates to:
  /// **'לוח הבניין'**
  String get tabBoard;

  /// Bottom navigation: shared parking
  ///
  /// In he, this message translates to:
  /// **'חניה'**
  String get tabParking;

  /// Bottom navigation: house committee and payments
  ///
  /// In he, this message translates to:
  /// **'ועד בית'**
  String get tabCommittee;

  /// Screen-reader label of the invitation QR code
  ///
  /// In he, this message translates to:
  /// **'קוד QR להצטרפות לבניין'**
  String get inviteQrLabel;

  /// No description provided for @inviteQrTitle.
  ///
  /// In he, this message translates to:
  /// **'הזמנה בסריקה'**
  String get inviteQrTitle;

  /// No description provided for @inviteQrExplain.
  ///
  /// In he, this message translates to:
  /// **'שכנים שסורקים את הקוד מגיעים ישר לבקשת הצטרפות. הגישה נפתחת רק אחרי אישור.'**
  String get inviteQrExplain;

  /// Button and page title: a printable notice for the lobby board
  ///
  /// In he, this message translates to:
  /// **'מודעה ללוח בלובי'**
  String get invitePosterOpen;

  /// No description provided for @inviteCopyLink.
  ///
  /// In he, this message translates to:
  /// **'העתקת הקישור'**
  String get inviteCopyLink;

  /// No description provided for @inviteLinkCopied.
  ///
  /// In he, this message translates to:
  /// **'הקישור הועתק'**
  String get inviteLinkCopied;

  /// No description provided for @invitePosterGreeting.
  ///
  /// In he, this message translates to:
  /// **'שכנים יקרים'**
  String get invitePosterGreeting;

  /// Invitation text on the lobby notice
  ///
  /// In he, this message translates to:
  /// **'הצטרפו ל״{building}״ ב{app}: לוח הבניין, בקשות בין שכנים ושיתוף חניות.'**
  String invitePosterBody(String building, String app);

  /// No description provided for @invitePosterScan.
  ///
  /// In he, this message translates to:
  /// **'סורקים במצלמה של הטלפון ושולחים בקשת הצטרפות'**
  String get invitePosterScan;

  /// No description provided for @invitePosterOrCode.
  ///
  /// In he, this message translates to:
  /// **'או מזינים באפליקציה את קוד הבניין'**
  String get invitePosterOrCode;

  /// No description provided for @commonCancel.
  ///
  /// In he, this message translates to:
  /// **'ביטול'**
  String get commonCancel;

  /// No description provided for @commonRetry.
  ///
  /// In he, this message translates to:
  /// **'ניסיון נוסף'**
  String get commonRetry;

  /// No description provided for @commonBack.
  ///
  /// In he, this message translates to:
  /// **'חזרה'**
  String get commonBack;

  /// No description provided for @commonSaving.
  ///
  /// In he, this message translates to:
  /// **'שומרים…'**
  String get commonSaving;

  /// Author name shown on the resident's own posts and replies
  ///
  /// In he, this message translates to:
  /// **'אני'**
  String get commonMe;

  /// Shown when an action is not available in the demo without a server
  ///
  /// In he, this message translates to:
  /// **'תצוגת עיצוב בלבד'**
  String get commonDesignPreviewOnly;

  /// No description provided for @commonNoPermission.
  ///
  /// In he, this message translates to:
  /// **'אין הרשאה'**
  String get commonNoPermission;

  /// No description provided for @commonNoBuildingAccess.
  ///
  /// In he, this message translates to:
  /// **'אין גישה לבניין'**
  String get commonNoBuildingAccess;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'he'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'he':
      return AppLocalizationsHe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
