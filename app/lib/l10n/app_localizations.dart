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

  /// The product name as written in this language
  ///
  /// In he, this message translates to:
  /// **'נייבור'**
  String get appName;

  /// Account menu item; shows both languages so anyone can find it
  ///
  /// In he, this message translates to:
  /// **'שפה · Language'**
  String get languageItem;

  /// No description provided for @languageTitle.
  ///
  /// In he, this message translates to:
  /// **'שפה'**
  String get languageTitle;

  /// No description provided for @languageHebrew.
  ///
  /// In he, this message translates to:
  /// **'עברית'**
  String get languageHebrew;

  /// No description provided for @languageEnglish.
  ///
  /// In he, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// Name of the monthly house committee charge
  ///
  /// In he, this message translates to:
  /// **'דמי ועד'**
  String get committeeMonthlyFeeTitle;

  /// Signature on answers written by the house committee
  ///
  /// In he, this message translates to:
  /// **'הוועד'**
  String get inquiryCommitteeName;

  /// Apartment label next to a building or an author, e.g. Apartment 12
  ///
  /// In he, this message translates to:
  /// **'דירה {apartment}'**
  String shellApartment(String apartment);

  /// Tag on the welcome screen of the demo that runs without a server
  ///
  /// In he, this message translates to:
  /// **'תצוגת פיתוח מקומית'**
  String get shellDevPreviewTag;

  /// No description provided for @shellWelcomeTitle.
  ///
  /// In he, this message translates to:
  /// **'בית אחד.\nהרבה שכנים טובים.'**
  String get shellWelcomeTitle;

  /// No description provided for @shellWelcomeText.
  ///
  /// In he, this message translates to:
  /// **'כל מה שקורה בבניין, במקום אחד פשוט.\nלהתעדכן, לעזור ולנהל את הבית יחד.'**
  String get shellWelcomeText;

  /// No description provided for @shellFeatureBoardTitle.
  ///
  /// In he, this message translates to:
  /// **'לוח אחד לכל הבניין'**
  String get shellFeatureBoardTitle;

  /// No description provided for @shellFeatureBoardText.
  ///
  /// In he, this message translates to:
  /// **'עדכונים קטנים, עזרה גדולה'**
  String get shellFeatureBoardText;

  /// No description provided for @shellFeatureHomeTitle.
  ///
  /// In he, this message translates to:
  /// **'הבית שלך במרכז'**
  String get shellFeatureHomeTitle;

  /// No description provided for @shellFeatureHomeText.
  ///
  /// In he, this message translates to:
  /// **'מידע ופניות הנוגעים לדירה שלך'**
  String get shellFeatureHomeText;

  /// No description provided for @shellFeatureTogetherTitle.
  ///
  /// In he, this message translates to:
  /// **'מנהלים יחד'**
  String get shellFeatureTogetherTitle;

  /// No description provided for @shellFeatureTogetherText.
  ///
  /// In he, this message translates to:
  /// **'הצטרפות באישור מנהלי הבניין והדירה'**
  String get shellFeatureTogetherText;

  /// No description provided for @shellEnterDemo.
  ///
  /// In he, this message translates to:
  /// **'כניסה לבניין לדוגמה'**
  String get shellEnterDemo;

  /// No description provided for @shellDemoNote.
  ///
  /// In he, this message translates to:
  /// **'נתוני הדגמה בלבד · השינויים נשמרים עד סגירת האפליקציה.\nכניסה עם Google זמינה כרגע בגרסה המחוברת הקיימת.'**
  String get shellDemoNote;

  /// No description provided for @shellBoardLoadFailed.
  ///
  /// In he, this message translates to:
  /// **'הבניין מעודכן, אבל לא הצלחנו לטעון את הלוח.'**
  String get shellBoardLoadFailed;

  /// Headline of the parking tab before the resident joined a building
  ///
  /// In he, this message translates to:
  /// **'מקום קטן. עזרה גדולה.'**
  String get shellParkingTitle;

  /// Inserted as {what} into shellPendingText and shellNotJoinedText, mid-sentence
  ///
  /// In he, this message translates to:
  /// **'החניות שהשכנים משתפים'**
  String get shellParkingWhat;

  /// Headline of the house committee tab before the resident joined a building
  ///
  /// In he, this message translates to:
  /// **'הבית שלנו, בניהול משותף.'**
  String get shellCommitteeTitle;

  /// Inserted as {what} into shellPendingText and shellNotJoinedText, mid-sentence
  ///
  /// In he, this message translates to:
  /// **'דמי הוועד והתשלומים של הבניין'**
  String get shellCommitteeWhat;

  /// Screen-reader label of the building selector in the header
  ///
  /// In he, this message translates to:
  /// **'בחירת בניין'**
  String get shellChooseBuilding;

  /// No description provided for @shellMyBuildings.
  ///
  /// In he, this message translates to:
  /// **'הבניינים שלי'**
  String get shellMyBuildings;

  /// No description provided for @shellCreateOrJoin.
  ///
  /// In he, this message translates to:
  /// **'יצירה או הצטרפות לבניין'**
  String get shellCreateOrJoin;

  /// Tooltip of the bell button: updates and join requests
  ///
  /// In he, this message translates to:
  /// **'עדכונים ובקשות'**
  String get shellUpdatesTooltip;

  /// No description provided for @shellPendingTitle.
  ///
  /// In he, this message translates to:
  /// **'הבקשה שלך ממתינה לאישור'**
  String get shellPendingTitle;

  /// No description provided for @shellNotJoinedTitle.
  ///
  /// In he, this message translates to:
  /// **'עדיין לא הצטרפת לבניין'**
  String get shellNotJoinedTitle;

  /// {what} is a plural noun phrase such as 'the neighbors' posts'
  ///
  /// In he, this message translates to:
  /// **'כשמנהל הבניין יאשר את הבקשה, יופיעו כאן {what}.'**
  String shellPendingText(String what);

  /// {what} is a plural noun phrase such as 'the neighbors' posts'
  ///
  /// In he, this message translates to:
  /// **'רק דיירי הבניין רואים את {what}. אפשר להצטרף עם קוד שקיבלת מהשכנים, או ליצור בניין חדש.'**
  String shellNotJoinedText(String what);

  /// No description provided for @shellJoinWithCode.
  ///
  /// In he, this message translates to:
  /// **'הצטרפות עם קוד'**
  String get shellJoinWithCode;

  /// No description provided for @shellCreateBuilding.
  ///
  /// In he, this message translates to:
  /// **'יצירת בניין חדש'**
  String get shellCreateBuilding;

  /// No description provided for @shellStartHere.
  ///
  /// In he, this message translates to:
  /// **'מתחילים כאן'**
  String get shellStartHere;

  /// Relative time: less than a minute ago
  ///
  /// In he, this message translates to:
  /// **'עכשיו'**
  String get shellJustNow;

  /// Relative time of a post, 1 to 59 minutes
  ///
  /// In he, this message translates to:
  /// **'{n, plural, =1{לפני דקה} =2{לפני שתי דקות} other{לפני {n} דקות}}'**
  String shellAgoMinutes(int n);

  /// Relative time of a post, 1 to 23 hours
  ///
  /// In he, this message translates to:
  /// **'{n, plural, =1{לפני שעה} =2{לפני שעתיים} other{לפני {n} שעות}}'**
  String shellAgoHours(int n);

  /// Relative time of a post, 1 to 6 days
  ///
  /// In he, this message translates to:
  /// **'{n, plural, =1{לפני יום} =2{לפני יומיים} other{לפני {n} ימים}}'**
  String shellAgoDays(int n);

  /// Number of replies to a post; also shown for zero
  ///
  /// In he, this message translates to:
  /// **'{count, plural, =1{תגובה אחת} other{{count} תגובות}}'**
  String shellReplyCount(int count);

  /// No description provided for @shellFieldRequired.
  ///
  /// In he, this message translates to:
  /// **'יש למלא את השדה'**
  String get shellFieldRequired;

  /// No description provided for @shellApartmentNumberLabel.
  ///
  /// In he, this message translates to:
  /// **'מספר הדירה'**
  String get shellApartmentNumberLabel;

  /// No description provided for @shellApartmentNumberHint.
  ///
  /// In he, this message translates to:
  /// **'למשל: 12'**
  String get shellApartmentNumberHint;

  /// No description provided for @shellApartmentDigitsOnly.
  ///
  /// In he, this message translates to:
  /// **'יש להזין מספר דירה בספרות בלבד'**
  String get shellApartmentDigitsOnly;

  /// Small line above the building board title
  ///
  /// In he, this message translates to:
  /// **'השיחה של הבניין'**
  String get boardEyebrow;

  /// No description provided for @boardSearchTooltip.
  ///
  /// In he, this message translates to:
  /// **'חיפוש ופרסומים קודמים'**
  String get boardSearchTooltip;

  /// No description provided for @boardNewPost.
  ///
  /// In he, this message translates to:
  /// **'פרסום חדש'**
  String get boardNewPost;

  /// Inserted as {what} into shellPendingText and shellNotJoinedText, mid-sentence
  ///
  /// In he, this message translates to:
  /// **'הפרסומים של השכנים'**
  String get boardNotResidentWhat;

  /// No description provided for @boardEmptyTitle.
  ///
  /// In he, this message translates to:
  /// **'עוד אין כאן פרסומים'**
  String get boardEmptyTitle;

  /// No description provided for @boardEmptyText.
  ///
  /// In he, this message translates to:
  /// **'יש משהו לשתף עם השכנים?'**
  String get boardEmptyText;

  /// No description provided for @boardLoadOlder.
  ///
  /// In he, this message translates to:
  /// **'טעינת פרסומים קודמים'**
  String get boardLoadOlder;

  /// No description provided for @boardLoadOlderFailed.
  ///
  /// In he, this message translates to:
  /// **'הטעינה נכשלה. אפשר לנסות שוב.'**
  String get boardLoadOlderFailed;

  /// Label of the pinned posts strip above the board
  ///
  /// In he, this message translates to:
  /// **'{count, plural, =1{נעוץ} other{{count} נעוצים}}'**
  String boardPinnedCount(int count);

  /// Single letter in the avatar when the author has no name (first letter of 'neighbor')
  ///
  /// In he, this message translates to:
  /// **'ש'**
  String get boardAuthorInitialFallback;

  /// Kind of post: a notice to the neighbors
  ///
  /// In he, this message translates to:
  /// **'מודעה'**
  String get boardKindNotice;

  /// Kind of post: a request for help from the neighbors
  ///
  /// In he, this message translates to:
  /// **'בקשת עזרה'**
  String get boardKindRequest;

  /// Status of a closed request
  ///
  /// In he, this message translates to:
  /// **'נפתר'**
  String get boardClosedSolved;

  /// Status of a closed notice
  ///
  /// In he, this message translates to:
  /// **'לא רלוונטי'**
  String get boardClosedNotRelevant;

  /// Tooltip of an emoji reaction the resident already gave
  ///
  /// In he, this message translates to:
  /// **'ביטול התגובה {emoji}'**
  String boardReactionRemove(String emoji);

  /// Tooltip of an emoji reaction the resident can add
  ///
  /// In he, this message translates to:
  /// **'הוספת תגובה {emoji}'**
  String boardReactionAdd(String emoji);

  /// No description provided for @boardReactionPick.
  ///
  /// In he, this message translates to:
  /// **'הוספת תגובה באימוג׳י'**
  String get boardReactionPick;

  /// No description provided for @boardPostOptions.
  ///
  /// In he, this message translates to:
  /// **'אפשרויות פרסום'**
  String get boardPostOptions;

  /// No description provided for @boardEditPost.
  ///
  /// In he, this message translates to:
  /// **'עריכת פרסום'**
  String get boardEditPost;

  /// No description provided for @boardReopen.
  ///
  /// In he, this message translates to:
  /// **'פתיחה מחדש'**
  String get boardReopen;

  /// No description provided for @boardMarkSolved.
  ///
  /// In he, this message translates to:
  /// **'סימון כנפתר'**
  String get boardMarkSolved;

  /// No description provided for @boardMarkNotRelevant.
  ///
  /// In he, this message translates to:
  /// **'לא רלוונטי יותר'**
  String get boardMarkNotRelevant;

  /// No description provided for @boardUnpin.
  ///
  /// In he, this message translates to:
  /// **'ביטול נעיצה'**
  String get boardUnpin;

  /// No description provided for @boardPin.
  ///
  /// In he, this message translates to:
  /// **'נעיצה בלוח'**
  String get boardPin;

  /// No description provided for @boardDeletePost.
  ///
  /// In he, this message translates to:
  /// **'מחיקת פרסום'**
  String get boardDeletePost;

  /// No description provided for @boardReportAndHide.
  ///
  /// In he, this message translates to:
  /// **'דיווח והסתרה'**
  String get boardReportAndHide;

  /// No description provided for @boardDeleteConfirmTitle.
  ///
  /// In he, this message translates to:
  /// **'למחוק את הפרסום?'**
  String get boardDeleteConfirmTitle;

  /// No description provided for @boardDeleteConfirmText.
  ///
  /// In he, this message translates to:
  /// **'גם התגובות לפרסום יימחקו.'**
  String get boardDeleteConfirmText;

  /// No description provided for @boardDeleteKeep.
  ///
  /// In he, this message translates to:
  /// **'להשאיר'**
  String get boardDeleteKeep;

  /// No description provided for @boardDeleteConfirm.
  ///
  /// In he, this message translates to:
  /// **'למחוק'**
  String get boardDeleteConfirm;

  /// No description provided for @boardReportTitle.
  ///
  /// In he, this message translates to:
  /// **'לדווח למנהלי הבניין?'**
  String get boardReportTitle;

  /// No description provided for @boardReportExplain.
  ///
  /// In he, this message translates to:
  /// **'התוכן יוסתר אצלך, ומנהלי הבניין יחליטו אם להסיר אותו. הכותב לא יראה מי דיווח.'**
  String get boardReportExplain;

  /// No description provided for @boardReportReasonLabel.
  ///
  /// In he, this message translates to:
  /// **'מה הבעיה? (לא חובה)'**
  String get boardReportReasonLabel;

  /// No description provided for @boardReportSent.
  ///
  /// In he, this message translates to:
  /// **'הדיווח נשלח למנהלי הבניין.'**
  String get boardReportSent;

  /// No description provided for @boardFormEyebrow.
  ///
  /// In he, this message translates to:
  /// **'רק לשכנים בבניין שלך'**
  String get boardFormEyebrow;

  /// No description provided for @boardFormTitleNew.
  ///
  /// In he, this message translates to:
  /// **'מה תרצה לשתף?'**
  String get boardFormTitleNew;

  /// No description provided for @boardFormTitleEdit.
  ///
  /// In he, this message translates to:
  /// **'עריכת הפרסום'**
  String get boardFormTitleEdit;

  /// No description provided for @boardFormHintRequest.
  ///
  /// In he, this message translates to:
  /// **'איזו עזרה תשמח לקבל?'**
  String get boardFormHintRequest;

  /// No description provided for @boardFormHintNotice.
  ///
  /// In he, this message translates to:
  /// **'עדכון קטן, שאלה או משהו טוב שקרה…'**
  String get boardFormHintNotice;

  /// No description provided for @boardFormEmpty.
  ///
  /// In he, this message translates to:
  /// **'יש לכתוב משהו לפני הפרסום'**
  String get boardFormEmpty;

  /// No description provided for @boardPublish.
  ///
  /// In he, this message translates to:
  /// **'פרסום בלוח'**
  String get boardPublish;

  /// No description provided for @boardSaveChange.
  ///
  /// In he, this message translates to:
  /// **'שמירת השינוי'**
  String get boardSaveChange;

  /// No description provided for @boardReplyOptions.
  ///
  /// In he, this message translates to:
  /// **'אפשרויות תגובה'**
  String get boardReplyOptions;

  /// No description provided for @boardEditReply.
  ///
  /// In he, this message translates to:
  /// **'עריכת תגובה'**
  String get boardEditReply;

  /// No description provided for @boardDeleteReply.
  ///
  /// In he, this message translates to:
  /// **'מחיקת תגובה'**
  String get boardDeleteReply;

  /// No description provided for @boardSave.
  ///
  /// In he, this message translates to:
  /// **'שמירה'**
  String get boardSave;

  /// No description provided for @boardPostUnavailable.
  ///
  /// In he, this message translates to:
  /// **'הפרסום אינו זמין בבניין הנוכחי.'**
  String get boardPostUnavailable;

  /// No description provided for @boardConversationTitle.
  ///
  /// In he, this message translates to:
  /// **'השיחה על הפרסום'**
  String get boardConversationTitle;

  /// No description provided for @boardCloseConversation.
  ///
  /// In he, this message translates to:
  /// **'סגירת שיחה'**
  String get boardCloseConversation;

  /// No description provided for @boardNoReplies.
  ///
  /// In he, this message translates to:
  /// **'עוד אין תגובות. אפשר להתחיל את השיחה.'**
  String get boardNoReplies;

  /// Small mark on a reply that was edited
  ///
  /// In he, this message translates to:
  /// **'נערך'**
  String get boardEdited;

  /// No description provided for @boardClosedForReplies.
  ///
  /// In he, this message translates to:
  /// **'הפרסום סגור לתגובות. הכותב יכול לפתוח אותו מחדש.'**
  String get boardClosedForReplies;

  /// No description provided for @boardReplyHint.
  ///
  /// In he, this message translates to:
  /// **'כותבים לשכנים…'**
  String get boardReplyHint;

  /// No description provided for @boardSendReply.
  ///
  /// In he, this message translates to:
  /// **'שליחת תגובה'**
  String get boardSendReply;

  /// No description provided for @boardSearchTitle.
  ///
  /// In he, this message translates to:
  /// **'חיפוש בלוח'**
  String get boardSearchTitle;

  /// No description provided for @boardSearchHint.
  ///
  /// In he, this message translates to:
  /// **'מילה מפרסום או מתגובה'**
  String get boardSearchHint;

  /// No description provided for @boardSearchNoPosts.
  ///
  /// In he, this message translates to:
  /// **'עוד אין פרסומים בלוח.'**
  String get boardSearchNoPosts;

  /// No description provided for @boardSearchNoMatches.
  ///
  /// In he, this message translates to:
  /// **'לא נמצאו פרסומים מתאימים.'**
  String get boardSearchNoMatches;

  /// Button that loads the next page of older posts in the search sheet
  ///
  /// In he, this message translates to:
  /// **'פרסומים קודמים'**
  String get boardSearchMore;

  /// No description provided for @boardReportsTitle.
  ///
  /// In he, this message translates to:
  /// **'דיווחים על תוכן'**
  String get boardReportsTitle;

  /// No description provided for @boardReportsExplain.
  ///
  /// In he, this message translates to:
  /// **'שכנים ביקשו לבדוק את התוכן הזה. הכותב אינו רואה מי דיווח.'**
  String get boardReportsExplain;

  /// Heading of a reported post, for building admins
  ///
  /// In he, this message translates to:
  /// **'פרסום של {author}'**
  String boardReportPostBy(String author);

  /// Heading of a reported reply, for building admins
  ///
  /// In he, this message translates to:
  /// **'תגובה של {author}'**
  String boardReportReplyBy(String author);

  /// How many neighbors reported the content
  ///
  /// In he, this message translates to:
  /// **'{count, plural, =1{דיווח אחד} other{{count} דיווחים}}'**
  String boardReportCount(int count);

  /// A reason a neighbor wrote when reporting content
  ///
  /// In he, this message translates to:
  /// **'סיבה: {reason}'**
  String boardReportReason(String reason);

  /// No description provided for @boardReportRemove.
  ///
  /// In he, this message translates to:
  /// **'הסרת התוכן'**
  String get boardReportRemove;

  /// No description provided for @boardReportKeep.
  ///
  /// In he, this message translates to:
  /// **'התוכן בסדר'**
  String get boardReportKeep;

  /// No description provided for @boardImagesSkipped.
  ///
  /// In he, this message translates to:
  /// **'חלק מהתמונות לא נוספו. אפשר לצרף JPG, PNG או WebP עד 2MB.'**
  String get boardImagesSkipped;

  /// No description provided for @boardImagesOpenFailed.
  ///
  /// In he, this message translates to:
  /// **'לא הצלחנו לפתוח את התמונות. אפשר לנסות שוב.'**
  String get boardImagesOpenFailed;

  /// No description provided for @boardImageRemove.
  ///
  /// In he, this message translates to:
  /// **'הסרת התמונה'**
  String get boardImageRemove;

  /// No description provided for @boardImagesAdd.
  ///
  /// In he, this message translates to:
  /// **'הוספת תמונות'**
  String get boardImagesAdd;

  /// No description provided for @boardImagesAddMore.
  ///
  /// In he, this message translates to:
  /// **'עוד תמונה'**
  String get boardImagesAddMore;

  /// No description provided for @boardImageCamera.
  ///
  /// In he, this message translates to:
  /// **'צילום תמונה'**
  String get boardImageCamera;

  /// Hint under the photo picker of a new post
  ///
  /// In he, this message translates to:
  /// **'עד {max} תמונות. התמונות יוקטנו לפני השליחה.'**
  String boardImagesHint(int max);

  /// Tooltip of the button that closes the full-screen photo viewer
  ///
  /// In he, this message translates to:
  /// **'סגירה'**
  String get boardPhotoClose;

  /// Screen-reader label of a photo attached to a post
  ///
  /// In he, this message translates to:
  /// **'תמונה מהפרסום'**
  String get boardPhotoLabel;

  /// No description provided for @boardPhotoFailed.
  ///
  /// In he, this message translates to:
  /// **'טעינת התמונה נכשלה. הקשה לניסיון חוזר'**
  String get boardPhotoFailed;

  /// Divider above the first post the resident has not read yet
  ///
  /// In he, this message translates to:
  /// **'לא נקרא'**
  String get boardUnread;

  /// No description provided for @committeeMonth1.
  ///
  /// In he, this message translates to:
  /// **'ינואר'**
  String get committeeMonth1;

  /// No description provided for @committeeMonth2.
  ///
  /// In he, this message translates to:
  /// **'פברואר'**
  String get committeeMonth2;

  /// No description provided for @committeeMonth3.
  ///
  /// In he, this message translates to:
  /// **'מרץ'**
  String get committeeMonth3;

  /// No description provided for @committeeMonth4.
  ///
  /// In he, this message translates to:
  /// **'אפריל'**
  String get committeeMonth4;

  /// No description provided for @committeeMonth5.
  ///
  /// In he, this message translates to:
  /// **'מאי'**
  String get committeeMonth5;

  /// No description provided for @committeeMonth6.
  ///
  /// In he, this message translates to:
  /// **'יוני'**
  String get committeeMonth6;

  /// No description provided for @committeeMonth7.
  ///
  /// In he, this message translates to:
  /// **'יולי'**
  String get committeeMonth7;

  /// No description provided for @committeeMonth8.
  ///
  /// In he, this message translates to:
  /// **'אוגוסט'**
  String get committeeMonth8;

  /// No description provided for @committeeMonth9.
  ///
  /// In he, this message translates to:
  /// **'ספטמבר'**
  String get committeeMonth9;

  /// No description provided for @committeeMonth10.
  ///
  /// In he, this message translates to:
  /// **'אוקטובר'**
  String get committeeMonth10;

  /// No description provided for @committeeMonth11.
  ///
  /// In he, this message translates to:
  /// **'נובמבר'**
  String get committeeMonth11;

  /// No description provided for @committeeMonth12.
  ///
  /// In he, this message translates to:
  /// **'דצמבר'**
  String get committeeMonth12;

  /// Short weekday name used in due dates, as in 'Tue 12/15'
  ///
  /// In he, this message translates to:
  /// **'יום ב׳'**
  String get committeeWeekdayMon;

  /// No description provided for @committeeWeekdayTue.
  ///
  /// In he, this message translates to:
  /// **'יום ג׳'**
  String get committeeWeekdayTue;

  /// No description provided for @committeeWeekdayWed.
  ///
  /// In he, this message translates to:
  /// **'יום ד׳'**
  String get committeeWeekdayWed;

  /// No description provided for @committeeWeekdayThu.
  ///
  /// In he, this message translates to:
  /// **'יום ה׳'**
  String get committeeWeekdayThu;

  /// No description provided for @committeeWeekdayFri.
  ///
  /// In he, this message translates to:
  /// **'יום ו׳'**
  String get committeeWeekdayFri;

  /// No description provided for @committeeWeekdaySat.
  ///
  /// In he, this message translates to:
  /// **'שבת'**
  String get committeeWeekdaySat;

  /// No description provided for @committeeWeekdaySun.
  ///
  /// In he, this message translates to:
  /// **'יום א׳'**
  String get committeeWeekdaySun;

  /// A due date: short weekday, then day and month as numbers
  ///
  /// In he, this message translates to:
  /// **'{weekday} {day}.{month}'**
  String committeeDate(String weekday, int day, int month);

  /// Name of a monthly fee charge with the month it belongs to
  ///
  /// In he, this message translates to:
  /// **'{title} · {month}'**
  String committeeTitleWithMonth(String title, String month);

  /// Payment method, as a choice in a list (next to bit and PayBox)
  ///
  /// In he, this message translates to:
  /// **'מזומן'**
  String get committeeMethodCash;

  /// Payment method inside a sentence, as in 'Paid with cash'
  ///
  /// In he, this message translates to:
  /// **'מזומן'**
  String get committeeMethodCashInline;

  /// No description provided for @committeeLinkFailed.
  ///
  /// In he, this message translates to:
  /// **'לא הצלחנו לפתוח את קישור התשלום.'**
  String get committeeLinkFailed;

  /// No description provided for @committeeHowPaidTitle.
  ///
  /// In he, this message translates to:
  /// **'איך שילמת?'**
  String get committeeHowPaidTitle;

  /// No description provided for @committeeHowPaidBody.
  ///
  /// In he, this message translates to:
  /// **'הוועד יקבל עדכון ויאשר את התשלום של {charge}.'**
  String committeeHowPaidBody(String charge);

  /// No description provided for @committeeReportThanks.
  ///
  /// In he, this message translates to:
  /// **'תודה! הוועד יאשר את התשלום.'**
  String get committeeReportThanks;

  /// No description provided for @committeeNotSaved.
  ///
  /// In he, this message translates to:
  /// **'לא נשמר'**
  String get committeeNotSaved;

  /// Dialog title: cancel a charge the committee opened
  ///
  /// In he, this message translates to:
  /// **'לבטל את {charge}?'**
  String committeeCancelTitle(String charge);

  /// No description provided for @committeeCancelBody.
  ///
  /// In he, this message translates to:
  /// **'החיוב ייעלם מהדף של כל הדיירים. תשלומים שכבר סומנו נשמרים ברישום.'**
  String get committeeCancelBody;

  /// No description provided for @committeeCancelCharge.
  ///
  /// In he, this message translates to:
  /// **'ביטול החיוב'**
  String get committeeCancelCharge;

  /// No description provided for @committeeChargeCancelled.
  ///
  /// In he, this message translates to:
  /// **'החיוב בוטל'**
  String get committeeChargeCancelled;

  /// No description provided for @committeeNotCancelled.
  ///
  /// In he, this message translates to:
  /// **'לא בוטל'**
  String get committeeNotCancelled;

  /// No description provided for @committeeEyebrow.
  ///
  /// In he, this message translates to:
  /// **'הבית שלנו, בניהול משותף'**
  String get committeeEyebrow;

  /// No description provided for @committeeHeading.
  ///
  /// In he, this message translates to:
  /// **'ועד הבית'**
  String get committeeHeading;

  /// No description provided for @committeeIntro.
  ///
  /// In he, this message translates to:
  /// **'כל התשלומים של הבניין, במקום אחד.'**
  String get committeeIntro;

  /// Names of the committee members, comma separated
  ///
  /// In he, this message translates to:
  /// **'הוועד: {names}'**
  String committeeMembersLine(String names);

  /// Button and form title: the committee opens a one-off charge
  ///
  /// In he, this message translates to:
  /// **'חיוב חדש'**
  String get committeeNewCharge;

  /// Button and form title: monthly fee and payment settings
  ///
  /// In he, this message translates to:
  /// **'דמי ועד ותשלום'**
  String get committeeFeeAndPayment;

  /// No description provided for @committeeLoading.
  ///
  /// In he, this message translates to:
  /// **'טוענים את דף הוועד…'**
  String get committeeLoading;

  /// No description provided for @committeeEmptyTitleCommittee.
  ///
  /// In he, this message translates to:
  /// **'מתחילים בדמי הוועד'**
  String get committeeEmptyTitleCommittee;

  /// No description provided for @committeeEmptyTitleResident.
  ///
  /// In he, this message translates to:
  /// **'אין כרגע תשלומים לוועד'**
  String get committeeEmptyTitleResident;

  /// No description provided for @committeeEmptyTextCommittee.
  ///
  /// In he, this message translates to:
  /// **'קובעים סכום חודשי ומדביקים קישור bit או PayBox. כל חודש ייפתח חיוב חדש לבד, וכל דייר יוכל לשלם בלחיצה.'**
  String get committeeEmptyTextCommittee;

  /// No description provided for @committeeEmptyTextResident.
  ///
  /// In he, this message translates to:
  /// **'כשהוועד יפתח חיוב, למשל דמי ועד או תיקון, הוא יופיע כאן עם כפתור תשלום.'**
  String get committeeEmptyTextResident;

  /// No description provided for @committeeSectionToPay.
  ///
  /// In he, this message translates to:
  /// **'לתשלום'**
  String get committeeSectionToPay;

  /// No description provided for @committeeSectionPaid.
  ///
  /// In he, this message translates to:
  /// **'שולם'**
  String get committeeSectionPaid;

  /// No description provided for @committeeDueBy.
  ///
  /// In he, this message translates to:
  /// **'לתשלום עד {date}'**
  String committeeDueBy(String date);

  /// Tag on a charge the resident reported as paid
  ///
  /// In he, this message translates to:
  /// **'ממתין לאישור הוועד'**
  String get committeeAwaitingConfirm;

  /// No description provided for @committeeOverdue.
  ///
  /// In he, this message translates to:
  /// **'עבר מועד התשלום'**
  String get committeeOverdue;

  /// No description provided for @committeePaidCount.
  ///
  /// In he, this message translates to:
  /// **'{paid} מתוך {total} דירות שילמו'**
  String committeePaidCount(int paid, int total);

  /// Button that opens a payment link; method is bit or PayBox
  ///
  /// In he, this message translates to:
  /// **'תשלום ב־{method}'**
  String committeePayWith(String method);

  /// No description provided for @committeeIPaid.
  ///
  /// In he, this message translates to:
  /// **'שילמתי'**
  String get committeeIPaid;

  /// No description provided for @committeeCashAllowed.
  ///
  /// In he, this message translates to:
  /// **'אפשר לשלם לוועד במזומן.'**
  String get committeeCashAllowed;

  /// The committee's own note about who takes cash
  ///
  /// In he, this message translates to:
  /// **'מזומן: {note}'**
  String committeeCashNote(String note);

  /// No description provided for @committeeWhoPaid.
  ///
  /// In he, this message translates to:
  /// **'מי שילם'**
  String get committeeWhoPaid;

  /// Button to the list of who paid, with how many reports wait for confirmation
  ///
  /// In he, this message translates to:
  /// **'מי שילם · {n} ממתינים לאישור'**
  String committeeWhoPaidWaiting(int n);

  /// No description provided for @committeeChargePublished.
  ///
  /// In he, this message translates to:
  /// **'החיוב פורסם לדיירים'**
  String get committeeChargePublished;

  /// No description provided for @committeeChargeIntro.
  ///
  /// In he, this message translates to:
  /// **'למשל תיקון דלת הכניסה. כל דירה תראה את החיוב עם כפתור תשלום.'**
  String get committeeChargeIntro;

  /// No description provided for @committeeChargeTitleLabel.
  ///
  /// In he, this message translates to:
  /// **'על מה משלמים?'**
  String get committeeChargeTitleLabel;

  /// No description provided for @committeeChargeTitleHint.
  ///
  /// In he, this message translates to:
  /// **'למשל תיקון דלת הכניסה'**
  String get committeeChargeTitleHint;

  /// No description provided for @committeeChargeTitleRequired.
  ///
  /// In he, this message translates to:
  /// **'יש לכתוב על מה החיוב'**
  String get committeeChargeTitleRequired;

  /// No description provided for @committeeChargeAmountLabel.
  ///
  /// In he, this message translates to:
  /// **'סכום לכל דירה'**
  String get committeeChargeAmountLabel;

  /// No description provided for @committeeChargeAmountInvalid.
  ///
  /// In he, this message translates to:
  /// **'יש להזין סכום בשקלים'**
  String get committeeChargeAmountInvalid;

  /// No description provided for @committeeChargeNotesLabel.
  ///
  /// In he, this message translates to:
  /// **'פרטים לדיירים (לא חובה)'**
  String get committeeChargeNotesLabel;

  /// No description provided for @committeeChargeNotesHint.
  ///
  /// In he, this message translates to:
  /// **'למשל: הצעת מחיר של המנעולן, אפשר לשלם גם במזומן'**
  String get committeeChargeNotesHint;

  /// No description provided for @committeeChargeSummary.
  ///
  /// In he, this message translates to:
  /// **'כל דירה תשלם {amount} עד {date}.'**
  String committeeChargeSummary(String amount, String date);

  /// No description provided for @committeeChargePublish.
  ///
  /// In he, this message translates to:
  /// **'פרסום החיוב'**
  String get committeeChargePublish;

  /// Validation of a payment link; name is bit or PayBox
  ///
  /// In he, this message translates to:
  /// **'יש להדביק את קישור {name} המלא, שמתחיל ב־https://'**
  String committeeLinkInvalid(String name);

  /// No description provided for @committeeSettingsSaved.
  ///
  /// In he, this message translates to:
  /// **'ההגדרות נשמרו'**
  String get committeeSettingsSaved;

  /// No description provided for @committeeMonthlyFee.
  ///
  /// In he, this message translates to:
  /// **'דמי ועד חודשיים'**
  String get committeeMonthlyFee;

  /// No description provided for @committeeMonthlyAmountLabel.
  ///
  /// In he, this message translates to:
  /// **'סכום לדירה'**
  String get committeeMonthlyAmountLabel;

  /// Hint: leaving the amount empty means there is no monthly fee
  ///
  /// In he, this message translates to:
  /// **'ריק = בלי'**
  String get committeeMonthlyAmountHint;

  /// No description provided for @committeeAmountTooHigh.
  ///
  /// In he, this message translates to:
  /// **'סכום גבוה מדי'**
  String get committeeAmountTooHigh;

  /// Label of a 1-28 picker: the day of the month the fee is due by
  ///
  /// In he, this message translates to:
  /// **'עד יום בחודש'**
  String get committeeDueDayLabel;

  /// No description provided for @committeeMonthlyExplain.
  ///
  /// In he, this message translates to:
  /// **'בכל חודש ייפתח לבד חיוב של דמי ועד לכל דירה.'**
  String get committeeMonthlyExplain;

  /// No description provided for @committeeHowToPay.
  ///
  /// In he, this message translates to:
  /// **'איך משלמים לוועד'**
  String get committeeHowToPay;

  /// No description provided for @committeeBitLinkLabel.
  ///
  /// In he, this message translates to:
  /// **'קישור לתשלום ב־bit (לא חובה)'**
  String get committeeBitLinkLabel;

  /// No description provided for @committeePayboxLinkLabel.
  ///
  /// In he, this message translates to:
  /// **'קישור לקבוצת PayBox (לא חובה)'**
  String get committeePayboxLinkLabel;

  /// No description provided for @committeeCashLabel.
  ///
  /// In he, this message translates to:
  /// **'מזומן: למי מוסרים? (לא חובה)'**
  String get committeeCashLabel;

  /// No description provided for @committeeCashHint.
  ///
  /// In he, this message translates to:
  /// **'למשל: לרונית מדירה 4'**
  String get committeeCashHint;

  /// No description provided for @committeeSave.
  ///
  /// In he, this message translates to:
  /// **'שמירה'**
  String get committeeSave;

  /// No description provided for @committeeMembersTitle.
  ///
  /// In he, this message translates to:
  /// **'חברי הוועד'**
  String get committeeMembersTitle;

  /// No description provided for @committeeMembersExplain.
  ///
  /// In he, this message translates to:
  /// **'מנהלי הבניין תמיד בוועד. אפשר לצרף עוד שכנים.'**
  String get committeeMembersExplain;

  /// No description provided for @committeeApartment.
  ///
  /// In he, this message translates to:
  /// **'דירה {apartment}'**
  String committeeApartment(String apartment);

  /// A member's apartment, with a note that they are a building admin
  ///
  /// In he, this message translates to:
  /// **'דירה {apartment} · מנהל/ת הבניין'**
  String committeeApartmentAdmin(String apartment);

  /// No description provided for @committeeStatusPaid.
  ///
  /// In he, this message translates to:
  /// **'שולם'**
  String get committeeStatusPaid;

  /// method is bit, PayBox or the inline word for cash
  ///
  /// In he, this message translates to:
  /// **'שולם ב־{method}'**
  String committeeStatusPaidWith(String method);

  /// No description provided for @committeeStatusReported.
  ///
  /// In he, this message translates to:
  /// **'הדייר סימן ששילם. מאשרים?'**
  String get committeeStatusReported;

  /// method is bit, PayBox or the inline word for cash
  ///
  /// In he, this message translates to:
  /// **'הדייר סימן ששילם ב־{method}. מאשרים?'**
  String committeeStatusReportedWith(String method);

  /// No description provided for @committeeStatusUnpaid.
  ///
  /// In he, this message translates to:
  /// **'עוד לא שולם'**
  String get committeeStatusUnpaid;

  /// No description provided for @committeePaymentsSummary.
  ///
  /// In he, this message translates to:
  /// **'{amount} לדירה · {paid} מתוך {total} שילמו'**
  String committeePaymentsSummary(String amount, int paid, int total);

  /// No description provided for @committeePaymentsPrivacy.
  ///
  /// In he, this message translates to:
  /// **'רק הוועד רואה את הרשימה הזאת. הדיירים רואים רק את המספר הכולל.'**
  String get committeePaymentsPrivacy;

  /// No description provided for @committeeSectionWaiting.
  ///
  /// In he, this message translates to:
  /// **'ממתינים לאישור'**
  String get committeeSectionWaiting;

  /// No description provided for @committeeSectionAll.
  ///
  /// In he, this message translates to:
  /// **'כל הדירות'**
  String get committeeSectionAll;

  /// No description provided for @committeeErrorAdmin.
  ///
  /// In he, this message translates to:
  /// **'מנהלי הבניין תמיד חברים בוועד.'**
  String get committeeErrorAdmin;

  /// No description provided for @committeeErrorChargeClosed.
  ///
  /// In he, this message translates to:
  /// **'החיוב הזה בוטל בינתיים. הרשימה מתעדכנת.'**
  String get committeeErrorChargeClosed;

  /// No description provided for @committeeErrorInvalid.
  ///
  /// In he, this message translates to:
  /// **'יש לבדוק את הפרטים שהזנת.'**
  String get committeeErrorInvalid;

  /// No description provided for @inquiryTimeToday.
  ///
  /// In he, this message translates to:
  /// **'היום {clock}'**
  String inquiryTimeToday(String clock);

  /// No description provided for @inquiryTimeYesterday.
  ///
  /// In he, this message translates to:
  /// **'אתמול {clock}'**
  String inquiryTimeYesterday(String clock);

  /// No description provided for @inquiryNoneOpen.
  ///
  /// In he, this message translates to:
  /// **'אין פניות שמחכות לטיפול.'**
  String get inquiryNoneOpen;

  /// How many inquiries wait for the committee
  ///
  /// In he, this message translates to:
  /// **'{n, plural, =1{1 פנייה פתוחה} other{{n} פניות פתוחות}}'**
  String inquiryOpenCount(int n);

  /// No description provided for @inquiryEntryResident.
  ///
  /// In he, this message translates to:
  /// **'שאלה, בקשה או תלונה? רק הוועד יראה אותה.'**
  String get inquiryEntryResident;

  /// Screen-reader label of the inquiries card; subtitle is the card's second line
  ///
  /// In he, this message translates to:
  /// **'פניות לוועד. {subtitle}'**
  String inquiryEntryLabel(String subtitle);

  /// Screen-reader label of the inquiries card when n have new messages
  ///
  /// In he, this message translates to:
  /// **'פניות לוועד. {subtitle} {n} חדשות.'**
  String inquiryEntryLabelUnread(String subtitle, int n);

  /// No description provided for @inquiryFromResidents.
  ///
  /// In he, this message translates to:
  /// **'פניות מהדיירים'**
  String get inquiryFromResidents;

  /// No description provided for @inquiryPrivateTitle.
  ///
  /// In he, this message translates to:
  /// **'פנייה פרטית לוועד'**
  String get inquiryPrivateTitle;

  /// No description provided for @inquiryListTitle.
  ///
  /// In he, this message translates to:
  /// **'פניות לוועד'**
  String get inquiryListTitle;

  /// No description provided for @inquirySent.
  ///
  /// In he, this message translates to:
  /// **'הפנייה נשלחה לוועד'**
  String get inquirySent;

  /// No description provided for @inquiryNew.
  ///
  /// In he, this message translates to:
  /// **'פנייה חדשה'**
  String get inquiryNew;

  /// No description provided for @inquiryIntroCommittee.
  ///
  /// In he, this message translates to:
  /// **'פניות פרטיות שהדיירים שלחו לוועד. רק חברי הוועד רואים אותן, והתשובה נשלחת בשם ״הוועד״.'**
  String get inquiryIntroCommittee;

  /// No description provided for @inquiryIntroResident.
  ///
  /// In he, this message translates to:
  /// **'הפנייה נשלחת רק לוועד, ולא מופיעה בלוח. אפשר להמשיך לכתוב באותה פנייה עד שהעניין נסגר.'**
  String get inquiryIntroResident;

  /// No description provided for @inquiryListLoading.
  ///
  /// In he, this message translates to:
  /// **'טוענים את הפניות…'**
  String get inquiryListLoading;

  /// No description provided for @inquiryEmptyTitleCommittee.
  ///
  /// In he, this message translates to:
  /// **'אין עדיין פניות'**
  String get inquiryEmptyTitleCommittee;

  /// No description provided for @inquiryEmptyTitleResident.
  ///
  /// In he, this message translates to:
  /// **'עוד לא פנית לוועד'**
  String get inquiryEmptyTitleResident;

  /// No description provided for @inquiryEmptyTextCommittee.
  ///
  /// In he, this message translates to:
  /// **'כשדייר ישלח פנייה פרטית, היא תופיע כאן.'**
  String get inquiryEmptyTextCommittee;

  /// No description provided for @inquiryEmptyTextResident.
  ///
  /// In he, this message translates to:
  /// **'למשל תקלה בבניין, בקשה, או משהו שלא נעים לכתוב בלוח.'**
  String get inquiryEmptyTextResident;

  /// No description provided for @inquirySectionWaiting.
  ///
  /// In he, this message translates to:
  /// **'מחכות לטיפול'**
  String get inquirySectionWaiting;

  /// No description provided for @inquirySectionOpen.
  ///
  /// In he, this message translates to:
  /// **'פתוחות'**
  String get inquirySectionOpen;

  /// No description provided for @inquirySectionHandled.
  ///
  /// In he, this message translates to:
  /// **'טופלו'**
  String get inquirySectionHandled;

  /// No description provided for @inquiryYours.
  ///
  /// In he, this message translates to:
  /// **'הפנייה שלך'**
  String get inquiryYours;

  /// Who sent an inquiry, as the committee sees it
  ///
  /// In he, this message translates to:
  /// **'{author} · דירה {apartment}'**
  String inquiryAuthorLine(String author, String apartment);

  /// No description provided for @inquiryNewMessage.
  ///
  /// In he, this message translates to:
  /// **'הודעה חדשה'**
  String get inquiryNewMessage;

  /// Tag on an inquiry the committee finished dealing with
  ///
  /// In he, this message translates to:
  /// **'טופל'**
  String get inquiryHandled;

  /// No description provided for @inquiryComposerExplain.
  ///
  /// In he, this message translates to:
  /// **'רק חברי הוועד יראו את הפנייה. השכנים לא רואים אותה.'**
  String get inquiryComposerExplain;

  /// No description provided for @inquirySubjectLabel.
  ///
  /// In he, this message translates to:
  /// **'נושא'**
  String get inquirySubjectLabel;

  /// No description provided for @inquirySubjectHint.
  ///
  /// In he, this message translates to:
  /// **'למשל: נזילה בחדר המדרגות'**
  String get inquirySubjectHint;

  /// No description provided for @inquirySubjectRequired.
  ///
  /// In he, this message translates to:
  /// **'יש לכתוב נושא'**
  String get inquirySubjectRequired;

  /// No description provided for @inquiryBodyLabel.
  ///
  /// In he, this message translates to:
  /// **'ההודעה'**
  String get inquiryBodyLabel;

  /// No description provided for @inquiryBodyRequired.
  ///
  /// In he, this message translates to:
  /// **'יש לכתוב הודעה'**
  String get inquiryBodyRequired;

  /// No description provided for @inquirySending.
  ///
  /// In he, this message translates to:
  /// **'שולחים…'**
  String get inquirySending;

  /// No description provided for @inquirySendToCommittee.
  ///
  /// In he, this message translates to:
  /// **'שליחה לוועד'**
  String get inquirySendToCommittee;

  /// No description provided for @inquiryMessageSent.
  ///
  /// In he, this message translates to:
  /// **'ההודעה נשלחה'**
  String get inquiryMessageSent;

  /// No description provided for @inquiryThreadTitle.
  ///
  /// In he, this message translates to:
  /// **'פנייה לוועד'**
  String get inquiryThreadTitle;

  /// No description provided for @inquiryThreadLoading.
  ///
  /// In he, this message translates to:
  /// **'טוענים את הפנייה…'**
  String get inquiryThreadLoading;

  /// Tag on an inquiry that is not handled yet
  ///
  /// In he, this message translates to:
  /// **'פתוחה'**
  String get inquiryOpen;

  /// No description provided for @inquiryThreadPrivacy.
  ///
  /// In he, this message translates to:
  /// **'רק הוועד רואה את השיחה הזו.'**
  String get inquiryThreadPrivacy;

  /// No description provided for @inquiryReopened.
  ///
  /// In he, this message translates to:
  /// **'הפנייה נפתחה מחדש'**
  String get inquiryReopened;

  /// No description provided for @inquiryMarkedHandled.
  ///
  /// In he, this message translates to:
  /// **'הפנייה סומנה כטופלה'**
  String get inquiryMarkedHandled;

  /// No description provided for @inquiryReopen.
  ///
  /// In he, this message translates to:
  /// **'פתיחה מחדש'**
  String get inquiryReopen;

  /// No description provided for @inquiryMarkHandled.
  ///
  /// In he, this message translates to:
  /// **'סימון ״טופל״'**
  String get inquiryMarkHandled;

  /// No description provided for @inquiryReplyHintCommittee.
  ///
  /// In he, this message translates to:
  /// **'תשובה בשם הוועד…'**
  String get inquiryReplyHintCommittee;

  /// No description provided for @inquiryReplyHintHandled.
  ///
  /// In he, this message translates to:
  /// **'כתיבה תפתח את הפנייה מחדש…'**
  String get inquiryReplyHintHandled;

  /// No description provided for @inquiryReplyHint.
  ///
  /// In he, this message translates to:
  /// **'הוספת הודעה…'**
  String get inquiryReplyHint;

  /// No description provided for @inquirySend.
  ///
  /// In he, this message translates to:
  /// **'שליחה'**
  String get inquirySend;

  /// No description provided for @inquiryErrorInvalid.
  ///
  /// In he, this message translates to:
  /// **'יש לכתוב נושא והודעה.'**
  String get inquiryErrorInvalid;

  /// No description provided for @inquiryErrorTryLater.
  ///
  /// In he, this message translates to:
  /// **'נשלחו הרבה פניות היום. אפשר להמשיך באחת הפניות הקיימות או לנסות שוב מחר.'**
  String get inquiryErrorTryLater;

  /// No description provided for @errorAccessDenied.
  ///
  /// In he, this message translates to:
  /// **'אין הרשאה לפעולה הזאת. יש לבדוק שהחשבון וההרשאות מעודכנים.'**
  String get errorAccessDenied;

  /// The server refused a join request: the person is already a member of this building or already asked to join
  ///
  /// In he, this message translates to:
  /// **'כבר קיימת חברות או בקשה לבניין הזה.'**
  String get errorAlreadyApplied;

  /// Same as errorAlreadyApplied, shown in the demo without a server (no final period in Hebrew)
  ///
  /// In he, this message translates to:
  /// **'כבר קיימת חברות או בקשה לבניין הזה'**
  String get errorAlreadyMemberOrApplied;

  /// No description provided for @errorLegalNotAccepted.
  ///
  /// In he, this message translates to:
  /// **'יש לאשר את תנאי השימוש לפני ההמשך.'**
  String get errorLegalNotAccepted;

  /// No description provided for @errorRateLimited.
  ///
  /// In he, this message translates to:
  /// **'בוצעו יותר מדי ניסיונות. אפשר לנסות שוב מאוחר יותר.'**
  String get errorRateLimited;

  /// A previous join request to this building was declined; a new one is allowed after 24 hours
  ///
  /// In he, this message translates to:
  /// **'הבקשה הקודמת לבניין הזה לא אושרה. אפשר לבקש שוב בעוד 24 שעות.'**
  String get errorTryLater;

  /// No description provided for @errorPostClosed.
  ///
  /// In he, this message translates to:
  /// **'הפרסום נסגר לתגובות.'**
  String get errorPostClosed;

  /// Replying to a board post that its author closed
  ///
  /// In he, this message translates to:
  /// **'הפרסום סגור'**
  String get errorPostIsClosed;

  /// The only building admin tried to leave the building or give up the admin role
  ///
  /// In he, this message translates to:
  /// **'מנהל הבניין האחרון צריך למנות מחליף או לארכב את הבניין לפני היציאה.'**
  String get errorLastBuildingAdmin;

  /// No description provided for @errorPhoneInvalid.
  ///
  /// In he, this message translates to:
  /// **'יש להזין מספר נייד ישראלי תקין, או להשאיר את השדה ריק.'**
  String get errorPhoneInvalid;

  /// No description provided for @errorPhoneTaken.
  ///
  /// In he, this message translates to:
  /// **'מספר הטלפון כבר משויך לחשבון אחר.'**
  String get errorPhoneTaken;

  /// An archived building cannot be restored while it has no approved building admin
  ///
  /// In he, this message translates to:
  /// **'נדרש מנהל בניין מאושר לפני שחזור הבניין.'**
  String get errorBuildingNeedsAdmin;

  /// No description provided for @errorMemberIsAdmin.
  ///
  /// In he, this message translates to:
  /// **'כדי להסיר מנהל בניין יש להסיר קודם את הרשאת הניהול שלו.'**
  String get errorMemberIsAdmin;

  /// Removing a resident who is still a building admin
  ///
  /// In he, this message translates to:
  /// **'יש להסיר קודם את הרשאת ניהול הבניין.'**
  String get errorRemoveAdminFirst;

  /// No description provided for @errorInvalidArgument.
  ///
  /// In he, this message translates to:
  /// **'יש לבדוק את הפרטים שהזנת.'**
  String get errorInvalidArgument;

  /// The join request was already handled by someone else or cancelled
  ///
  /// In he, this message translates to:
  /// **'הבקשה כבר השתנתה. נסה לרענן.'**
  String get errorInvalidState;

  /// No description provided for @errorBuildingExists.
  ///
  /// In he, this message translates to:
  /// **'כבר קיים בניין עם הכתובת והשם האלה.'**
  String get errorBuildingExists;

  /// No description provided for @errorActionFailed.
  ///
  /// In he, this message translates to:
  /// **'לא הצלחנו להשלים את הפעולה. אפשר לנסות שוב.'**
  String get errorActionFailed;

  /// No description provided for @errorNoConnection.
  ///
  /// In he, this message translates to:
  /// **'לא הצלחנו להתחבר כרגע. בדוק את החיבור ונסה שוב.'**
  String get errorNoConnection;

  /// The resident's own name in their profile
  ///
  /// In he, this message translates to:
  /// **'יש להזין שם באורך 2–100 תווים'**
  String get errorNameLength;

  /// An admin tried to remove themselves from the residents list; they should use the 'leave building' action instead
  ///
  /// In he, this message translates to:
  /// **'כדי לעזוב משתמשים ביציאה מהבניין.'**
  String get errorLeaveViaExit;

  /// No description provided for @errorReplyNotFound.
  ///
  /// In he, this message translates to:
  /// **'התגובה לא נמצאה'**
  String get errorReplyNotFound;

  /// A reply on the building board that is empty or too long
  ///
  /// In he, this message translates to:
  /// **'תגובה לא תקינה'**
  String get errorReplyInvalid;

  /// The explanation attached to a content report is over 300 characters
  ///
  /// In he, this message translates to:
  /// **'הסבר ארוך מדי'**
  String get errorReasonTooLong;

  /// No description provided for @errorReportOwnContent.
  ///
  /// In he, this message translates to:
  /// **'אי אפשר לדווח על תוכן שכתבת.'**
  String get errorReportOwnContent;

  /// No description provided for @errorBuildingDetailsInvalid.
  ///
  /// In he, this message translates to:
  /// **'פרטי בניין לא תקינים'**
  String get errorBuildingDetailsInvalid;

  /// The name of a home (household) is over 60 characters
  ///
  /// In he, this message translates to:
  /// **'שם הבית ארוך מדי'**
  String get errorHomeNameTooLong;

  /// No description provided for @errorApartmentDigitsOnly.
  ///
  /// In he, this message translates to:
  /// **'מספר הדירה חייב להכיל ספרות בלבד'**
  String get errorApartmentDigitsOnly;

  /// A join request that no longer exists
  ///
  /// In he, this message translates to:
  /// **'הבקשה לא נמצאה'**
  String get errorRequestNotFound;

  /// No description provided for @errorPhotosInvalid.
  ///
  /// In he, this message translates to:
  /// **'תמונות לא תקינות'**
  String get errorPhotosInvalid;

  /// No description provided for @errorPhotoNotFound.
  ///
  /// In he, this message translates to:
  /// **'התמונה לא נמצאה'**
  String get errorPhotoNotFound;

  /// Posting on the building board before the join request was approved
  ///
  /// In he, this message translates to:
  /// **'נדרש אישור הצטרפות'**
  String get errorJoinApprovalRequired;

  /// A board post that is empty or too long
  ///
  /// In he, this message translates to:
  /// **'תוכן לא תקין'**
  String get errorContentInvalid;

  /// No description provided for @errorPostNotFound.
  ///
  /// In he, this message translates to:
  /// **'הפרסום לא נמצא'**
  String get errorPostNotFound;

  /// Editing a board post that is not yours, or saving it empty or too long
  ///
  /// In he, this message translates to:
  /// **'לא ניתן לערוך'**
  String get errorCannotEdit;

  /// Only the author of a board post can close or reopen it
  ///
  /// In he, this message translates to:
  /// **'רק הכותב יכול לשנות מצב'**
  String get errorOnlyAuthorCanChangeStatus;

  /// Pinning a board post requires a building admin
  ///
  /// In he, this message translates to:
  /// **'נדרשת הרשאת מנהל'**
  String get errorAdminPermissionRequired;

  /// No description provided for @errorBuildingCodeInvalid.
  ///
  /// In he, this message translates to:
  /// **'קוד הבניין אינו תקין'**
  String get errorBuildingCodeInvalid;

  /// No description provided for @errorSignInAgain.
  ///
  /// In he, this message translates to:
  /// **'יש להתחבר מחדש'**
  String get errorSignInAgain;

  /// Title of the platform admin console (for the app's operators, not building admins)
  ///
  /// In he, this message translates to:
  /// **'ניהול המערכת'**
  String get platformTitle;

  /// No description provided for @platformSubtitle.
  ///
  /// In he, this message translates to:
  /// **'משתמשים, בניינים ובקשות · שינויים נשמרים ביומן'**
  String get platformSubtitle;

  /// No description provided for @platformCrashTestTooltip.
  ///
  /// In he, this message translates to:
  /// **'שליחת דיווח בדיקה לניטור הקריסות'**
  String get platformCrashTestTooltip;

  /// No description provided for @platformCrashTestSent.
  ///
  /// In he, this message translates to:
  /// **'נשלח דיווח בדיקה. הוא יופיע ב־Sentry תוך דקה.'**
  String get platformCrashTestSent;

  /// No description provided for @platformCrashTestFailed.
  ///
  /// In he, this message translates to:
  /// **'הדיווח לא נשלח. כדאי לבדוק את SENTRY_DSN.'**
  String get platformCrashTestFailed;

  /// No description provided for @platformSearch.
  ///
  /// In he, this message translates to:
  /// **'חיפוש'**
  String get platformSearch;

  /// No description provided for @platformNoResults.
  ///
  /// In he, this message translates to:
  /// **'לא נמצאו תוצאות'**
  String get platformNoResults;

  /// Button: previous page of results
  ///
  /// In he, this message translates to:
  /// **'הקודם'**
  String get platformPrevious;

  /// Button: next page of results
  ///
  /// In he, this message translates to:
  /// **'הבא'**
  String get platformNext;

  /// Current page number of the results list
  ///
  /// In he, this message translates to:
  /// **'עמוד {page}'**
  String platformPage(int page);

  /// No description provided for @platformPreviewOnly.
  ///
  /// In he, this message translates to:
  /// **'זוהי תצוגת עיצוב בלבד'**
  String get platformPreviewOnly;

  /// No description provided for @platformSectionUsers.
  ///
  /// In he, this message translates to:
  /// **'משתמשים'**
  String get platformSectionUsers;

  /// No description provided for @platformSectionBuildings.
  ///
  /// In he, this message translates to:
  /// **'בניינים'**
  String get platformSectionBuildings;

  /// Console tab: join requests
  ///
  /// In he, this message translates to:
  /// **'בקשות'**
  String get platformSectionApplications;

  /// No description provided for @platformSectionAudit.
  ///
  /// In he, this message translates to:
  /// **'יומן פעולות'**
  String get platformSectionAudit;

  /// No description provided for @platformActionArchive.
  ///
  /// In he, this message translates to:
  /// **'ארכוב בניין'**
  String get platformActionArchive;

  /// No description provided for @platformActionRestore.
  ///
  /// In he, this message translates to:
  /// **'שחזור בניין'**
  String get platformActionRestore;

  /// Console action: approve a join request on behalf of the building
  ///
  /// In he, this message translates to:
  /// **'אישור מטעם הבניין'**
  String get platformActionApproveBuilding;

  /// No description provided for @platformArchiveExplain.
  ///
  /// In he, this message translates to:
  /// **'הבניין ייסגר לפעילות לכל הדיירים וההיסטוריה תישמר.'**
  String get platformArchiveExplain;

  /// No description provided for @platformRestoreExplain.
  ///
  /// In he, this message translates to:
  /// **'הבניין יחזור לפעילות ולהצטרפות עם ההרשאות הקיימות.'**
  String get platformRestoreExplain;

  /// No description provided for @platformApproveBuildingExplain.
  ///
  /// In he, this message translates to:
  /// **'האישור הוא מטעם הבניין. בדירה עם מנהל נדרש גם אישור מנהל הדירה.'**
  String get platformApproveBuildingExplain;

  /// No description provided for @platformActionReason.
  ///
  /// In he, this message translates to:
  /// **'סיבת הפעולה'**
  String get platformActionReason;

  /// No description provided for @platformActionReasonRequired.
  ///
  /// In he, this message translates to:
  /// **'יש לציין סיבה קצרה לפעולה'**
  String get platformActionReasonRequired;

  /// No description provided for @platformSaving.
  ///
  /// In he, this message translates to:
  /// **'שומר…'**
  String get platformSaving;

  /// No description provided for @platformConfirmAction.
  ///
  /// In he, this message translates to:
  /// **'אישור הפעולה'**
  String get platformConfirmAction;

  /// No description provided for @platformFieldPhone.
  ///
  /// In he, this message translates to:
  /// **'טלפון'**
  String get platformFieldPhone;

  /// Field label: how many active buildings the user belongs to
  ///
  /// In he, this message translates to:
  /// **'בניינים פעילים'**
  String get platformFieldActiveBuildings;

  /// No description provided for @platformFieldPermission.
  ///
  /// In he, this message translates to:
  /// **'הרשאה'**
  String get platformFieldPermission;

  /// No description provided for @platformRolePlatformAdmin.
  ///
  /// In he, this message translates to:
  /// **'מנהל מערכת'**
  String get platformRolePlatformAdmin;

  /// No description provided for @platformRoleUser.
  ///
  /// In he, this message translates to:
  /// **'משתמש'**
  String get platformRoleUser;

  /// No description provided for @platformFieldStatus.
  ///
  /// In he, this message translates to:
  /// **'מצב'**
  String get platformFieldStatus;

  /// No description provided for @platformStatusArchived.
  ///
  /// In he, this message translates to:
  /// **'בארכיון'**
  String get platformStatusArchived;

  /// No description provided for @platformStatusActive.
  ///
  /// In he, this message translates to:
  /// **'פעיל'**
  String get platformStatusActive;

  /// No description provided for @platformStatusInactive.
  ///
  /// In he, this message translates to:
  /// **'לא פעיל'**
  String get platformStatusInactive;

  /// No description provided for @platformFieldResidents.
  ///
  /// In he, this message translates to:
  /// **'דיירים'**
  String get platformFieldResidents;

  /// No description provided for @platformFieldPendingRequests.
  ///
  /// In he, this message translates to:
  /// **'בקשות ממתינות'**
  String get platformFieldPendingRequests;

  /// Field label shown only when the building has no approved building admin
  ///
  /// In he, this message translates to:
  /// **'ניהול'**
  String get platformFieldManagement;

  /// No description provided for @platformNoBuildingAdmin.
  ///
  /// In he, this message translates to:
  /// **'אין מנהל בניין מאושר'**
  String get platformNoBuildingAdmin;

  /// Second line of a join request row: building name and apartment number
  ///
  /// In he, this message translates to:
  /// **'{building} · דירה {apartment}'**
  String platformApplicationSubtitle(String building, String apartment);

  /// No description provided for @platformFieldBuildingApproval.
  ///
  /// In he, this message translates to:
  /// **'אישור בניין'**
  String get platformFieldBuildingApproval;

  /// No description provided for @platformFieldApartmentApproval.
  ///
  /// In he, this message translates to:
  /// **'אישור דירה'**
  String get platformFieldApartmentApproval;

  /// No description provided for @platformApprovalReceived.
  ///
  /// In he, this message translates to:
  /// **'התקבל'**
  String get platformApprovalReceived;

  /// No description provided for @platformApprovalPending.
  ///
  /// In he, this message translates to:
  /// **'ממתין'**
  String get platformApprovalPending;

  /// The apartment has no residents yet, so no apartment admin needs to approve
  ///
  /// In he, this message translates to:
  /// **'דירה חדשה — לא נדרש'**
  String get platformApartmentApprovalNotNeeded;

  /// No description provided for @platformApprovalPendingApartmentAdmin.
  ///
  /// In he, this message translates to:
  /// **'ממתין למנהל הדירה'**
  String get platformApprovalPendingApartmentAdmin;

  /// No description provided for @platformFieldBuilding.
  ///
  /// In he, this message translates to:
  /// **'בניין'**
  String get platformFieldBuilding;

  /// No description provided for @platformFieldReason.
  ///
  /// In he, this message translates to:
  /// **'סיבה'**
  String get platformFieldReason;

  /// No description provided for @platformFieldTime.
  ///
  /// In he, this message translates to:
  /// **'מועד'**
  String get platformFieldTime;

  /// Field label in the audit log: technical id of the record the action was applied to
  ///
  /// In he, this message translates to:
  /// **'מזהה יעד'**
  String get platformFieldTargetId;

  /// No description provided for @platformAuditJoin.
  ///
  /// In he, this message translates to:
  /// **'בקשת הצטרפות'**
  String get platformAuditJoin;

  /// No description provided for @platformAuditLeave.
  ///
  /// In he, this message translates to:
  /// **'יציאה מבניין'**
  String get platformAuditLeave;

  /// No description provided for @platformAuditApproveBuilding.
  ///
  /// In he, this message translates to:
  /// **'אישור הצטרפות מטעם הבניין'**
  String get platformAuditApproveBuilding;

  /// No description provided for @platformAuditApproveApartment.
  ///
  /// In he, this message translates to:
  /// **'אישור הצטרפות מטעם הדירה'**
  String get platformAuditApproveApartment;

  /// No description provided for @platformAuditArchive.
  ///
  /// In he, this message translates to:
  /// **'ארכוב בניין'**
  String get platformAuditArchive;

  /// No description provided for @platformAuditProfileUpdated.
  ///
  /// In he, this message translates to:
  /// **'עריכת פרופיל'**
  String get platformAuditProfileUpdated;

  /// No description provided for @platformAuditBuildingAdminGranted.
  ///
  /// In he, this message translates to:
  /// **'מינוי מנהל בניין'**
  String get platformAuditBuildingAdminGranted;

  /// No description provided for @platformAuditBuildingAdminRevoked.
  ///
  /// In he, this message translates to:
  /// **'הסרת הרשאת מנהל בניין'**
  String get platformAuditBuildingAdminRevoked;

  /// No description provided for @platformAuditConsoleArchive.
  ///
  /// In he, this message translates to:
  /// **'ארכוב בניין דרך ניהול המערכת'**
  String get platformAuditConsoleArchive;

  /// No description provided for @platformAuditConsoleRestore.
  ///
  /// In he, this message translates to:
  /// **'שחזור בניין דרך ניהול המערכת'**
  String get platformAuditConsoleRestore;

  /// No description provided for @platformAuditConsoleApproveBuilding.
  ///
  /// In he, this message translates to:
  /// **'אישור הצטרפות דרך ניהול המערכת'**
  String get platformAuditConsoleApproveBuilding;

  /// No description provided for @platformAuditPlatformAdminGranted.
  ///
  /// In he, this message translates to:
  /// **'הענקת הרשאת מנהל מערכת'**
  String get platformAuditPlatformAdminGranted;

  /// Audit log: the apartment admin role passed to another resident of the apartment
  ///
  /// In he, this message translates to:
  /// **'העברת ניהול דירה'**
  String get platformAuditApartmentAdminSuccession;

  /// Audit log entry whose action code has no name yet
  ///
  /// In he, this message translates to:
  /// **'פעולה: {action}'**
  String platformAuditOther(String action);

  /// Title of the sheet where the resident switches between buildings
  ///
  /// In he, this message translates to:
  /// **'הבניינים שלי'**
  String get menuMyBuildings;

  /// No description provided for @menuMyBuildingsExplain.
  ///
  /// In he, this message translates to:
  /// **'בוחרים בית, ומקבלים רק את מה ששייך אליו.'**
  String get menuMyBuildingsExplain;

  /// No description provided for @menuCreateBuilding.
  ///
  /// In he, this message translates to:
  /// **'יצירת בניין חדש'**
  String get menuCreateBuilding;

  /// No description provided for @menuJoinWithCode.
  ///
  /// In he, this message translates to:
  /// **'הצטרפות עם קוד בניין'**
  String get menuJoinWithCode;

  /// No description provided for @menuInviteTitle.
  ///
  /// In he, this message translates to:
  /// **'מזמינים את השכנים'**
  String get menuInviteTitle;

  /// No description provided for @menuJoinCodeLabel.
  ///
  /// In he, this message translates to:
  /// **'קוד ההצטרפות לבניין'**
  String get menuJoinCodeLabel;

  /// Screen-reader label of the building code
  ///
  /// In he, this message translates to:
  /// **'קוד הבניין {code}'**
  String menuCodeSemantics(String code);

  /// No description provided for @menuCodeCopied.
  ///
  /// In he, this message translates to:
  /// **'קוד הבניין הועתק'**
  String get menuCodeCopied;

  /// No description provided for @menuCopyCode.
  ///
  /// In he, this message translates to:
  /// **'העתקת קוד'**
  String get menuCopyCode;

  /// Invitation text copied to the clipboard, to be pasted into a chat with neighbors
  ///
  /// In he, this message translates to:
  /// **'הצטרפו ל״{building}״ ב{app}:\n{link}\nקוד הבניין: {code}'**
  String menuInviteMessage(
    String building,
    String app,
    String link,
    String code,
  );

  /// No description provided for @menuInviteCopied.
  ///
  /// In he, this message translates to:
  /// **'ההזמנה הועתקה. אפשר להדביק ולשלוח.'**
  String get menuInviteCopied;

  /// No description provided for @menuCopyInvite.
  ///
  /// In he, this message translates to:
  /// **'העתקת הזמנה עם קישור'**
  String get menuCopyInvite;

  /// No description provided for @menuLobbyQr.
  ///
  /// In he, this message translates to:
  /// **'קוד QR ללובי'**
  String get menuLobbyQr;

  /// Button: replace the building code with a new one
  ///
  /// In he, this message translates to:
  /// **'החלפת הקוד'**
  String get menuRotateCode;

  /// No description provided for @menuCodeExplainLive.
  ///
  /// In he, this message translates to:
  /// **'הקוד מאפשר בקשת הצטרפות; הגישה נפתחת לאחר אישור.'**
  String get menuCodeExplainLive;

  /// Shown in the demo without a server
  ///
  /// In he, this message translates to:
  /// **'בתצוגה המקומית הקוד עובד באותה הפעלה בלבד.'**
  String get menuCodeExplainDemo;

  /// No description provided for @menuArchiveConfirmTitle.
  ///
  /// In he, this message translates to:
  /// **'לארכב את הבניין?'**
  String get menuArchiveConfirmTitle;

  /// No description provided for @menuLeaveConfirmTitle.
  ///
  /// In he, this message translates to:
  /// **'לצאת מהבניין?'**
  String get menuLeaveConfirmTitle;

  /// No description provided for @menuArchiveConfirmBody.
  ///
  /// In he, this message translates to:
  /// **'הפעילות ב־{building} תיסגר לכל הדיירים, והצטרפות חדשה תיחסם. המידע וההיסטוריה יישמרו.'**
  String menuArchiveConfirmBody(String building);

  /// No description provided for @menuLeaveConfirmBody.
  ///
  /// In he, this message translates to:
  /// **'הגישה שלך ל־{building} תיסגר. כדי לחזור תידרש בקשת הצטרפות חדשה ואישור.'**
  String menuLeaveConfirmBody(String building);

  /// Button: close the building for activity and keep its history
  ///
  /// In he, this message translates to:
  /// **'ארכוב הבניין'**
  String get menuArchiveBuilding;

  /// No description provided for @menuLeaveBuilding.
  ///
  /// In he, this message translates to:
  /// **'יציאה מהבניין'**
  String get menuLeaveBuilding;

  /// No description provided for @menuActionFailed.
  ///
  /// In he, this message translates to:
  /// **'לא ניתן להשלים את הפעולה'**
  String get menuActionFailed;

  /// Button that closes an error dialog
  ///
  /// In he, this message translates to:
  /// **'הבנתי'**
  String get menuGotIt;

  /// No description provided for @menuArchived.
  ///
  /// In he, this message translates to:
  /// **'הבניין הועבר לארכיון'**
  String get menuArchived;

  /// No description provided for @menuLeft.
  ///
  /// In he, this message translates to:
  /// **'יצאת מהבניין'**
  String get menuLeft;

  /// No description provided for @menuRotateConfirmTitle.
  ///
  /// In he, this message translates to:
  /// **'להחליף את קוד ההצטרפות?'**
  String get menuRotateConfirmTitle;

  /// No description provided for @menuRotateConfirmBody.
  ///
  /// In he, this message translates to:
  /// **'הקוד הנוכחי וההזמנות שנשלחו איתו יפסיקו לעבוד. דיירים שכבר הצטרפו לא יושפעו.'**
  String get menuRotateConfirmBody;

  /// No description provided for @menuCodeRotated.
  ///
  /// In he, this message translates to:
  /// **'קוד הבניין הוחלף'**
  String get menuCodeRotated;

  /// No description provided for @menuDeleteAccountTitle.
  ///
  /// In he, this message translates to:
  /// **'למחוק את החשבון?'**
  String get menuDeleteAccountTitle;

  /// No description provided for @menuDeleteAccountBody.
  ///
  /// In he, this message translates to:
  /// **'השם, הטלפון, החברות בבניינים, הפרסומים והתגובות שלך יימחקו. אי אפשר לשחזר את החשבון לאחר המחיקה.'**
  String get menuDeleteAccountBody;

  /// No description provided for @menuDeleteAccount.
  ///
  /// In he, this message translates to:
  /// **'מחיקת החשבון'**
  String get menuDeleteAccount;

  /// No description provided for @menuDeleteAccountFailed.
  ///
  /// In he, this message translates to:
  /// **'לא ניתן למחוק את החשבון כעת'**
  String get menuDeleteAccountFailed;

  /// Title of the form for naming the household (the people of one apartment)
  ///
  /// In he, this message translates to:
  /// **'שם הבית שלכם'**
  String get menuHouseholdTitle;

  /// No description provided for @menuHouseholdExplain.
  ///
  /// In he, this message translates to:
  /// **'שם משותף לבני הבית, למשל משפחת כהן. אפשר להשאיר ריק.'**
  String get menuHouseholdExplain;

  /// No description provided for @menuHouseholdLabel.
  ///
  /// In he, this message translates to:
  /// **'שם הבית'**
  String get menuHouseholdLabel;

  /// No description provided for @menuHouseholdSave.
  ///
  /// In he, this message translates to:
  /// **'שמירת שם הבית'**
  String get menuHouseholdSave;

  /// Small heading above the form for creating a building
  ///
  /// In he, this message translates to:
  /// **'בית חדש ב{app}'**
  String menuCreateEyebrow(String app);

  /// No description provided for @menuCreateTitle.
  ///
  /// In he, this message translates to:
  /// **'נעים להכיר, שכנים.'**
  String get menuCreateTitle;

  /// No description provided for @menuCreateExplain.
  ///
  /// In he, this message translates to:
  /// **'כמה פרטים והבניין מוכן. אין צורך להזין מראש את כל הדירות.'**
  String get menuCreateExplain;

  /// No description provided for @menuBuildingNameLabel.
  ///
  /// In he, this message translates to:
  /// **'שם הבניין · לא חובה'**
  String get menuBuildingNameLabel;

  /// No description provided for @menuBuildingNameHint.
  ///
  /// In he, this message translates to:
  /// **'אם משאירים ריק, תוצג הכתובת'**
  String get menuBuildingNameHint;

  /// No description provided for @menuHouseholdNameLabel.
  ///
  /// In he, this message translates to:
  /// **'שם הבית שלך · לא חובה'**
  String get menuHouseholdNameLabel;

  /// No description provided for @menuHouseholdNameHint.
  ///
  /// In he, this message translates to:
  /// **'למשל: משפחת כהן'**
  String get menuHouseholdNameHint;

  /// No description provided for @menuFirstAdminTitle.
  ///
  /// In he, this message translates to:
  /// **'אתה המנהל הראשון'**
  String get menuFirstAdminTitle;

  /// No description provided for @menuFirstAdminBody.
  ///
  /// In he, this message translates to:
  /// **'תקבל הרשאות מנהל בניין, ועד ומנהל הדירה שלך. בהמשך תוכל לצרף מנהלים נוספים.'**
  String get menuFirstAdminBody;

  /// No description provided for @menuCreating.
  ///
  /// In he, this message translates to:
  /// **'יוצרים…'**
  String get menuCreating;

  /// No description provided for @menuCreateSubmit.
  ///
  /// In he, this message translates to:
  /// **'יוצרים את הבניין'**
  String get menuCreateSubmit;

  /// Small welcoming heading at the top of the home tab
  ///
  /// In he, this message translates to:
  /// **'טוב להיות בבית'**
  String get homeEyebrow;

  /// No description provided for @homeGreeting.
  ///
  /// In he, this message translates to:
  /// **'שלום, {name} 👋'**
  String homeGreeting(String name);

  /// Used in the greeting in place of a first name when the resident has none
  ///
  /// In he, this message translates to:
  /// **'שכן'**
  String get homeGreetingNeighbor;

  /// No description provided for @homeTagline.
  ///
  /// In he, this message translates to:
  /// **'הדברים הקטנים שמחברים את הבניין.'**
  String get homeTagline;

  /// No description provided for @homeStartTitle.
  ///
  /// In he, this message translates to:
  /// **'מתחילים עם הבניין שלך'**
  String get homeStartTitle;

  /// No description provided for @homeStartExplain.
  ///
  /// In he, this message translates to:
  /// **'אפשר ליצור בניין או להצטרף עם קוד.'**
  String get homeStartExplain;

  /// No description provided for @homeYourHome.
  ///
  /// In he, this message translates to:
  /// **'הבית שלך'**
  String get homeYourHome;

  /// Tag shown when the app runs with sample data and no server
  ///
  /// In he, this message translates to:
  /// **'נתוני הדגמה'**
  String get homeDemoData;

  /// No description provided for @homeNameHousehold.
  ///
  /// In he, this message translates to:
  /// **'לתת שם לבית'**
  String get homeNameHousehold;

  /// No description provided for @homeEditHousehold.
  ///
  /// In he, this message translates to:
  /// **'עריכת שם הבית'**
  String get homeEditHousehold;

  /// No description provided for @homeTodayTitle.
  ///
  /// In he, this message translates to:
  /// **'מה עושים היום?'**
  String get homeTodayTitle;

  /// No description provided for @homeActionCreate.
  ///
  /// In he, this message translates to:
  /// **'יצירת בניין'**
  String get homeActionCreate;

  /// No description provided for @homeActionCreateSub.
  ///
  /// In he, this message translates to:
  /// **'מתחילים בית חדש'**
  String get homeActionCreateSub;

  /// No description provided for @homeActionPost.
  ///
  /// In he, this message translates to:
  /// **'לפרסם בלוח'**
  String get homeActionPost;

  /// No description provided for @homeActionPostSub.
  ///
  /// In he, this message translates to:
  /// **'עדכון או בקשת עזרה'**
  String get homeActionPostSub;

  /// No description provided for @homeActionJoin.
  ///
  /// In he, this message translates to:
  /// **'הצטרפות לבניין'**
  String get homeActionJoin;

  /// No description provided for @homeActionJoinSub.
  ///
  /// In he, this message translates to:
  /// **'עם הקוד שקיבלת'**
  String get homeActionJoinSub;

  /// No description provided for @homeActionBoardSub.
  ///
  /// In he, this message translates to:
  /// **'מה חדש אצל השכנים'**
  String get homeActionBoardSub;

  /// No description provided for @homeNewsTitle.
  ///
  /// In he, this message translates to:
  /// **'מה חדש בבניין'**
  String get homeNewsTitle;

  /// No description provided for @homeAllPosts.
  ///
  /// In he, this message translates to:
  /// **'לכל הפרסומים'**
  String get homeAllPosts;

  /// No description provided for @homeEmptyTitle.
  ///
  /// In he, this message translates to:
  /// **'הלוח שלכם מתחיל כאן'**
  String get homeEmptyTitle;

  /// No description provided for @homeEmptyText.
  ///
  /// In he, this message translates to:
  /// **'עדכון ראשון הוא דרך טובה להגיד שלום.'**
  String get homeEmptyText;

  /// Tag on a post the building admin pinned to the top of the board
  ///
  /// In he, this message translates to:
  /// **'נעוץ'**
  String get homePinned;

  /// Line under a post on the home tab. replies is an already translated count, such as '3 replies'
  ///
  /// In he, this message translates to:
  /// **'{replies} · לפתיחת השיחה'**
  String homeOpenConversation(String replies);

  /// No description provided for @homeMeetTitle.
  ///
  /// In he, this message translates to:
  /// **'נעים להכיר'**
  String get homeMeetTitle;

  /// No description provided for @homeNeighborsTitle.
  ///
  /// In he, this message translates to:
  /// **'השכנים, קרוב מתמיד'**
  String get homeNeighborsTitle;

  /// No description provided for @homeNeighborsBody.
  ///
  /// In he, this message translates to:
  /// **'פניות פרטיות לדירה יתווספו בהמשך.\nהתוכן שלהן יהיה גלוי רק למשתתפים.'**
  String get homeNeighborsBody;

  /// Short label of a small tile; one line
  ///
  /// In he, this message translates to:
  /// **'אין חוב לוועד'**
  String get myHomeNoDebt;

  /// Short label of a small tile showing the amount owed to the house committee; one line
  ///
  /// In he, this message translates to:
  /// **'לתשלום לוועד'**
  String get myHomeStatDue;

  /// Short label of a small tile: parking the resident shared or booked; one line
  ///
  /// In he, this message translates to:
  /// **'חניות פעילות'**
  String get myHomeStatParking;

  /// Short label of a small tile: the resident's own open requests on the board; one line
  ///
  /// In he, this message translates to:
  /// **'בקשות פתוחות'**
  String get myHomeStatRequests;

  /// No description provided for @myHomeDueTitle.
  ///
  /// In he, this message translates to:
  /// **'לתשלום לוועד'**
  String get myHomeDueTitle;

  /// Link that opens the house committee tab
  ///
  /// In he, this message translates to:
  /// **'לוועד הבית'**
  String get myHomeToCommittee;

  /// No description provided for @myHomeChargesFailed.
  ///
  /// In he, this message translates to:
  /// **'לא הצלחנו לטעון את התשלומים.'**
  String get myHomeChargesFailed;

  /// No description provided for @myHomeChargesNone.
  ///
  /// In he, this message translates to:
  /// **'אין תשלומים פתוחים. הכול מסודר.'**
  String get myHomeChargesNone;

  /// Shown under a short list when more rows exist
  ///
  /// In he, this message translates to:
  /// **'ועוד {count}'**
  String myHomeMore(int count);

  /// No description provided for @myHomeParkingTitle.
  ///
  /// In he, this message translates to:
  /// **'החניות שלי'**
  String get myHomeParkingTitle;

  /// Link that opens the parking tab
  ///
  /// In he, this message translates to:
  /// **'לחניה'**
  String get myHomeToParking;

  /// No description provided for @myHomeParkingFailed.
  ///
  /// In he, this message translates to:
  /// **'לא הצלחנו לטעון את החניות.'**
  String get myHomeParkingFailed;

  /// No description provided for @myHomeParkingNone.
  ///
  /// In he, this message translates to:
  /// **'אין כרגע חניה ששיתפת או הזמנת.'**
  String get myHomeParkingNone;

  /// No description provided for @myHomePostsTitle.
  ///
  /// In he, this message translates to:
  /// **'הפרסומים שלי'**
  String get myHomePostsTitle;

  /// No description provided for @myHomeNewPost.
  ///
  /// In he, this message translates to:
  /// **'פרסום חדש'**
  String get myHomeNewPost;

  /// No description provided for @myHomePostsNone.
  ///
  /// In he, this message translates to:
  /// **'עוד לא פרסמת בלוח. בקשה או עדכון יופיעו כאן.'**
  String get myHomePostsNone;

  /// No description provided for @myHomeChargeReported.
  ///
  /// In he, this message translates to:
  /// **'סימנת ששילמת · ממתין לאישור הוועד'**
  String get myHomeChargeReported;

  /// No description provided for @myHomeChargeLate.
  ///
  /// In he, this message translates to:
  /// **'עבר המועד · {date}'**
  String myHomeChargeLate(String date);

  /// Payment deadline
  ///
  /// In he, this message translates to:
  /// **'עד {date}'**
  String myHomeChargeDue(String date);

  /// The resident shared their parking space and someone booked it
  ///
  /// In he, this message translates to:
  /// **'שיתפת · הוזמנה'**
  String get myHomeParkingSharedBooked;

  /// No description provided for @myHomeParkingSharedBookedBy.
  ///
  /// In he, this message translates to:
  /// **'שיתפת · הוזמנה על ידי {name}'**
  String myHomeParkingSharedBookedBy(String name);

  /// No description provided for @myHomeParkingSharedFree.
  ///
  /// In he, this message translates to:
  /// **'שיתפת · עדיין פנויה'**
  String get myHomeParkingSharedFree;

  /// The resident booked a parking space that belongs to this apartment
  ///
  /// In he, this message translates to:
  /// **'הזמנת · של דירה {apartment}'**
  String myHomeParkingBooked(String apartment);

  /// Title of a parking row. space is the space's label, possibly followed by its level
  ///
  /// In he, this message translates to:
  /// **'חניה {space}'**
  String myHomeParkingSpace(String space);

  /// Time range of a parking share
  ///
  /// In he, this message translates to:
  /// **'{from} עד {to}'**
  String myHomeParkingRange(String from, String to);

  /// Marks a parking share that is under way
  ///
  /// In he, this message translates to:
  /// **'עכשיו'**
  String get myHomeNow;

  /// No description provided for @myHomePostRequestDone.
  ///
  /// In he, this message translates to:
  /// **'בקשה · טופלה'**
  String get myHomePostRequestDone;

  /// No description provided for @myHomePostRequestOpen.
  ///
  /// In he, this message translates to:
  /// **'בקשה · פתוחה'**
  String get myHomePostRequestOpen;

  /// Kind of board post: a notice, as opposed to a request
  ///
  /// In he, this message translates to:
  /// **'עדכון'**
  String get myHomePostUpdate;

  /// No description provided for @myHomePostReplies.
  ///
  /// In he, this message translates to:
  /// **'{count, plural, =0{אין תגובות עדיין} =1{תגובה אחת} other{{count} תגובות}}'**
  String myHomePostReplies(int count);

  /// No description provided for @residentsUnavailable.
  ///
  /// In he, this message translates to:
  /// **'הבניין אינו זמין כעת.'**
  String get residentsUnavailable;

  /// No description provided for @residentsManageTitle.
  ///
  /// In he, this message translates to:
  /// **'מידע וניהול הבניין'**
  String get residentsManageTitle;

  /// No description provided for @residentsApartment.
  ///
  /// In he, this message translates to:
  /// **'דירה {apartment}'**
  String residentsApartment(String apartment);

  /// No description provided for @residentsRoleBuildingAdmin.
  ///
  /// In he, this message translates to:
  /// **'מנהל בניין'**
  String get residentsRoleBuildingAdmin;

  /// No description provided for @residentsRoleResident.
  ///
  /// In he, this message translates to:
  /// **'דייר בבניין'**
  String get residentsRoleResident;

  /// No description provided for @residentsRoleApartmentAdmin.
  ///
  /// In he, this message translates to:
  /// **'מנהל הדירה'**
  String get residentsRoleApartmentAdmin;

  /// No description provided for @residentsArchiveExplain.
  ///
  /// In he, this message translates to:
  /// **'ארכוב סוגר את הבניין לפעילות ולהצטרפות ושומר את ההיסטוריה.'**
  String get residentsArchiveExplain;

  /// No description provided for @residentsDemoteExplain.
  ///
  /// In he, this message translates to:
  /// **'אפשר להסיר את הרשאת ניהול הבניין. החברות בבניין נשמרת.'**
  String get residentsDemoteExplain;

  /// No description provided for @residentsPromoteExplain.
  ///
  /// In he, this message translates to:
  /// **'מנהל בניין יכול לאשר הצטרפות, למנות מנהלים ולארכב את הבניין.'**
  String get residentsPromoteExplain;

  /// No description provided for @residentsDemote.
  ///
  /// In he, this message translates to:
  /// **'הסרת הרשאת מנהל בניין'**
  String get residentsDemote;

  /// No description provided for @residentsPromote.
  ///
  /// In he, this message translates to:
  /// **'מינוי למנהל בניין'**
  String get residentsPromote;

  /// No description provided for @residentsRemove.
  ///
  /// In he, this message translates to:
  /// **'הסרה מהבניין'**
  String get residentsRemove;

  /// No description provided for @residentsRemoveConfirmTitle.
  ///
  /// In he, this message translates to:
  /// **'להסיר את {name} מהבניין?'**
  String residentsRemoveConfirmTitle(String name);

  /// No description provided for @residentsPromoteConfirmTitle.
  ///
  /// In he, this message translates to:
  /// **'למנות את {name} למנהל בניין?'**
  String residentsPromoteConfirmTitle(String name);

  /// No description provided for @residentsDemoteConfirmTitle.
  ///
  /// In he, this message translates to:
  /// **'להסיר את הרשאת הניהול של {name}?'**
  String residentsDemoteConfirmTitle(String name);

  /// No description provided for @residentsRemoveConfirmBody.
  ///
  /// In he, this message translates to:
  /// **'הגישה ללוח, לדיירים ולחניון תיסגר, והזמנות חניה עתידיות יבוטלו. כדי לחזור תידרש בקשת הצטרפות חדשה.'**
  String get residentsRemoveConfirmBody;

  /// No description provided for @residentsRoleConfirmBody.
  ///
  /// In he, this message translates to:
  /// **'השינוי נוגע לניהול הבניין. תפקיד מנהל הדירה נשמר.'**
  String get residentsRoleConfirmBody;

  /// No description provided for @residentsConfirmChange.
  ///
  /// In he, this message translates to:
  /// **'אישור השינוי'**
  String get residentsConfirmChange;

  /// No description provided for @residentsTitle.
  ///
  /// In he, this message translates to:
  /// **'השכנים בבניין'**
  String get residentsTitle;

  /// No description provided for @residentsSortedExplain.
  ///
  /// In he, this message translates to:
  /// **'מסודרים לפי דירה · מנהל הבית מופיע ראשון'**
  String get residentsSortedExplain;

  /// Single letter shown in the round avatar of a resident who has no name (first letter of 'neighbor')
  ///
  /// In he, this message translates to:
  /// **'ש'**
  String get residentsAvatarFallback;

  /// The signed-in resident's own row in the residents list
  ///
  /// In he, this message translates to:
  /// **'{name} (אני)'**
  String residentsNameMine(String name);

  /// No description provided for @residentsEmpty.
  ///
  /// In he, this message translates to:
  /// **'אין כרגע דיירים להצגה.'**
  String get residentsEmpty;

  /// No description provided for @glassLoading.
  ///
  /// In he, this message translates to:
  /// **'טוענים…'**
  String get glassLoading;

  /// Text of a test error report an admin sends to check that crash reporting works; read by developers
  ///
  /// In he, this message translates to:
  /// **'בדיקת ניטור קריסות מתוך ניהול המערכת (אפשר להתעלם)'**
  String get crashTestMessage;

  /// Error when sign-in returned to the app through an unexpected address
  ///
  /// In he, this message translates to:
  /// **'כתובת החזרה מהכניסה אינה תקינה.'**
  String get authBadReturnAddress;

  /// No description provided for @joinRequestSent.
  ///
  /// In he, this message translates to:
  /// **'הבקשה נשלחה. נעדכן אותך כשההצטרפות תאושר.'**
  String get joinRequestSent;

  /// Title of the sheet listing updates and join requests
  ///
  /// In he, this message translates to:
  /// **'עדכונים ובקשות'**
  String get joinUpdatesTitle;

  /// No description provided for @joinUpdatesIntro.
  ///
  /// In he, this message translates to:
  /// **'הגישה לתוכן הבניין נפתחת רק אחרי האישורים הנדרשים.'**
  String get joinUpdatesIntro;

  /// No description provided for @joinUpToDateTitle.
  ///
  /// In he, this message translates to:
  /// **'הכול מעודכן'**
  String get joinUpToDateTitle;

  /// No description provided for @joinUpToDateBody.
  ///
  /// In he, this message translates to:
  /// **'אין כרגע עדכונים חדשים או בקשות.'**
  String get joinUpToDateBody;

  /// No description provided for @joinAcceptedTitle.
  ///
  /// In he, this message translates to:
  /// **'התקבלת לבניין'**
  String get joinAcceptedTitle;

  /// No description provided for @joinAcceptedBody.
  ///
  /// In he, this message translates to:
  /// **'ההצטרפות ל{building} אושרה. ברוכים הבאים!'**
  String joinAcceptedBody(String building);

  /// No description provided for @joinOpenBuilding.
  ///
  /// In he, this message translates to:
  /// **'לפתוח את הבניין'**
  String get joinOpenBuilding;

  /// Button: opens the messages sent to the house committee
  ///
  /// In he, this message translates to:
  /// **'לפניות לוועד'**
  String get joinToInquiries;

  /// No description provided for @joinMyRequests.
  ///
  /// In he, this message translates to:
  /// **'בקשות ההצטרפות שלי'**
  String get joinMyRequests;

  /// Tag shown only in the demo without a server, above buttons that simulate the admins' approvals
  ///
  /// In he, this message translates to:
  /// **'כלי בדיקה · הדמיית מנהלים'**
  String get joinDemoAdminsTag;

  /// No description provided for @joinApproveBuilding.
  ///
  /// In he, this message translates to:
  /// **'אישור הצטרפות לבניין'**
  String get joinApproveBuilding;

  /// Demo only: simulates the building admin approving the request
  ///
  /// In he, this message translates to:
  /// **'הדמיית אישור מנהל הבניין'**
  String get joinDemoApproveBuilding;

  /// No description provided for @joinApproveApartment.
  ///
  /// In he, this message translates to:
  /// **'אישור הצטרפות לדירה'**
  String get joinApproveApartment;

  /// Demo only: simulates the apartment admin approving the request
  ///
  /// In he, this message translates to:
  /// **'הדמיית אישור מנהל הדירה'**
  String get joinDemoApproveApartment;

  /// Button: the applicant withdraws their own join request
  ///
  /// In he, this message translates to:
  /// **'ביטול הבקשה'**
  String get joinWithdraw;

  /// Button: an admin rejects someone's join request
  ///
  /// In he, this message translates to:
  /// **'דחיית הבקשה'**
  String get joinReject;

  /// No description provided for @joinApartmentLabel.
  ///
  /// In he, this message translates to:
  /// **'דירה {apartment}'**
  String joinApartmentLabel(String apartment);

  /// Row label: whose approval this is
  ///
  /// In he, this message translates to:
  /// **'מנהל הבניין'**
  String get joinBuildingAdmin;

  /// Row label: whose approval this is
  ///
  /// In he, this message translates to:
  /// **'מנהל הדירה'**
  String get joinApartmentAdmin;

  /// No description provided for @joinNewApartmentMine.
  ///
  /// In he, this message translates to:
  /// **'דירה חדשה: לאחר אישור הבניין תהיה מנהל הדירה הראשון.'**
  String get joinNewApartmentMine;

  /// No description provided for @joinNewApartmentOther.
  ///
  /// In he, this message translates to:
  /// **'דירה חדשה: המצטרף הראשון יהפוך למנהל הדירה.'**
  String get joinNewApartmentOther;

  /// No description provided for @joinApproved.
  ///
  /// In he, this message translates to:
  /// **'אושר'**
  String get joinApproved;

  /// No description provided for @joinWaiting.
  ///
  /// In he, this message translates to:
  /// **'ממתין לאישור'**
  String get joinWaiting;

  /// No description provided for @joinApprovedSwitch.
  ///
  /// In he, this message translates to:
  /// **'ההצטרפות אושרה. אפשר לעבור לבניין החדש למעלה.'**
  String get joinApprovedSwitch;

  /// No description provided for @joinRejectTitle.
  ///
  /// In he, this message translates to:
  /// **'לדחות את הבקשה של {name}?'**
  String joinRejectTitle(String name);

  /// No description provided for @joinRejectBody.
  ///
  /// In he, this message translates to:
  /// **'המבקש יקבל עדכון שהבקשה לא אושרה, ויוכל לשלוח בקשה חדשה.'**
  String get joinRejectBody;

  /// Quotation marks around a quoted message inside an update
  ///
  /// In he, this message translates to:
  /// **'״{text}״'**
  String joinUpdateQuote(String text);

  /// No description provided for @joinUpdateRejectedTitle.
  ///
  /// In he, this message translates to:
  /// **'הבקשה לא אושרה'**
  String get joinUpdateRejectedTitle;

  /// No description provided for @joinUpdateRejectedBody.
  ///
  /// In he, this message translates to:
  /// **'בקשת ההצטרפות ל{building} לא אושרה. אפשר לבדוק את הפרטים ולשלוח בקשה חדשה.'**
  String joinUpdateRejectedBody(String building);

  /// No description provided for @joinUpdateRemovedTitle.
  ///
  /// In he, this message translates to:
  /// **'החברות בבניין הסתיימה'**
  String get joinUpdateRemovedTitle;

  /// No description provided for @joinUpdateRemovedBody.
  ///
  /// In he, this message translates to:
  /// **'מנהל הבניין הסיר את החברות שלך ב{building}.'**
  String joinUpdateRemovedBody(String building);

  /// No description provided for @joinUpdateBoardReplyTitle.
  ///
  /// In he, this message translates to:
  /// **'תגובה חדשה לפרסום שלך'**
  String get joinUpdateBoardReplyTitle;

  /// No description provided for @joinUpdateBoardReportTitle.
  ///
  /// In he, this message translates to:
  /// **'דיווח על תוכן בלוח'**
  String get joinUpdateBoardReportTitle;

  /// No description provided for @joinUpdateBoardReportHint.
  ///
  /// In he, this message translates to:
  /// **'אפשר לטפל בדיווח ממסך מידע וניהול הבניין.'**
  String get joinUpdateBoardReportHint;

  /// No description provided for @joinUpdateParkingBookedTitle.
  ///
  /// In he, this message translates to:
  /// **'החניה שלכם הוזמנה'**
  String get joinUpdateParkingBookedTitle;

  /// A neighbor booked the home's shared parking space
  ///
  /// In he, this message translates to:
  /// **'חניה {space}{when} · {building}'**
  String joinUpdateParkingBookedBody(
    String space,
    String when,
    String building,
  );

  /// No description provided for @joinUpdateParkingBookingCancelledTitle.
  ///
  /// In he, this message translates to:
  /// **'הזמנת חניה בוטלה'**
  String get joinUpdateParkingBookingCancelledTitle;

  /// No description provided for @joinUpdateParkingBookingCancelledBody.
  ///
  /// In he, this message translates to:
  /// **'חניה {space}{when} חזרה להיות פנויה לשכנים.'**
  String joinUpdateParkingBookingCancelledBody(String space, String when);

  /// No description provided for @joinUpdateParkingOfferCancelledTitle.
  ///
  /// In he, this message translates to:
  /// **'שיתוף החניה בוטל'**
  String get joinUpdateParkingOfferCancelledTitle;

  /// The owner stopped sharing a parking space the resident had booked
  ///
  /// In he, this message translates to:
  /// **'חניה {space}{when} כבר אינה שמורה לך.'**
  String joinUpdateParkingOfferCancelledBody(String space, String when);

  /// No description provided for @joinUpdateInquiryTitle.
  ///
  /// In he, this message translates to:
  /// **'פנייה חדשה לוועד'**
  String get joinUpdateInquiryTitle;

  /// No description provided for @joinUpdateInquiryReplyTitle.
  ///
  /// In he, this message translates to:
  /// **'הוועד ענה לפנייה שלך'**
  String get joinUpdateInquiryReplyTitle;

  /// No description provided for @joinUpdateGenericTitle.
  ///
  /// In he, this message translates to:
  /// **'עדכון חדש'**
  String get joinUpdateGenericTitle;

  /// No description provided for @joinCodeRequired.
  ///
  /// In he, this message translates to:
  /// **'יש להזין את קוד הבניין'**
  String get joinCodeRequired;

  /// No description provided for @joinCodeNotFound.
  ///
  /// In he, this message translates to:
  /// **'לא נמצא בניין עם הקוד הזה'**
  String get joinCodeNotFound;

  /// No description provided for @joinFormEyebrow.
  ///
  /// In he, this message translates to:
  /// **'מצטרפים לשכנים'**
  String get joinFormEyebrow;

  /// No description provided for @joinFormTitle.
  ///
  /// In he, this message translates to:
  /// **'יש לך מקום כאן.'**
  String get joinFormTitle;

  /// No description provided for @joinFormIntro.
  ///
  /// In he, this message translates to:
  /// **'מזינים את הקוד שקיבלת ממנהל הבניין.'**
  String get joinFormIntro;

  /// No description provided for @joinCodeLabel.
  ///
  /// In he, this message translates to:
  /// **'קוד בניין'**
  String get joinCodeLabel;

  /// Shown only in the demo without a server
  ///
  /// In he, this message translates to:
  /// **'קוד לבדיקה: NEIGHBOR. בדירות 1, 2 ו־12 יש מנהל דירה.'**
  String get joinDemoCodeHint;

  /// No description provided for @joinCheckCode.
  ///
  /// In he, this message translates to:
  /// **'בדיקת הקוד'**
  String get joinCheckCode;

  /// No description provided for @joinCheckingApartment.
  ///
  /// In he, this message translates to:
  /// **'בודקים את הדירה…'**
  String get joinCheckingApartment;

  /// No description provided for @joinCheckApartmentAgain.
  ///
  /// In he, this message translates to:
  /// **'בדיקת הדירה מחדש'**
  String get joinCheckApartmentAgain;

  /// A home is the household living in an apartment
  ///
  /// In he, this message translates to:
  /// **'מצטרפים לבית קיים'**
  String get joinExistingHomeTitle;

  /// No description provided for @joinNewHomeTitle.
  ///
  /// In he, this message translates to:
  /// **'בית חדש בבניין'**
  String get joinNewHomeTitle;

  /// No description provided for @joinNeedsBothApprovals.
  ///
  /// In he, this message translates to:
  /// **'הבקשה תועבר לאישור מנהל הבניין ומנהל הבית. נדרשים שני האישורים לפני פתיחת הגישה.'**
  String get joinNeedsBothApprovals;

  /// No description provided for @joinExistingHomeNote.
  ///
  /// In he, this message translates to:
  /// **'הבקשה תועבר לאישור מנהל הבניין. שם הבית הקיים נשמר.'**
  String get joinExistingHomeNote;

  /// No description provided for @joinNewHomeNote.
  ///
  /// In he, this message translates to:
  /// **'לאחר אישור מנהל הבניין תהיו מנהלי הבית הראשונים.'**
  String get joinNewHomeNote;

  /// No description provided for @joinHouseholdLabel.
  ///
  /// In he, this message translates to:
  /// **'שם הבית · לא חובה'**
  String get joinHouseholdLabel;

  /// No description provided for @joinHouseholdHint.
  ///
  /// In he, this message translates to:
  /// **'למשל: משפחת כהן'**
  String get joinHouseholdHint;

  /// No description provided for @joinFloorLabel.
  ///
  /// In he, this message translates to:
  /// **'קומה · לא חובה'**
  String get joinFloorLabel;

  /// No description provided for @joinSubmit.
  ///
  /// In he, this message translates to:
  /// **'שליחת בקשת הצטרפות'**
  String get joinSubmit;

  /// No description provided for @addressStreetCity.
  ///
  /// In he, this message translates to:
  /// **'רחוב ועיר'**
  String get addressStreetCity;

  /// No description provided for @addressRequired.
  ///
  /// In he, this message translates to:
  /// **'יש להזין כתובת'**
  String get addressRequired;

  /// No description provided for @addressTooLong.
  ///
  /// In he, this message translates to:
  /// **'הכתובת ארוכה מדי'**
  String get addressTooLong;

  /// No description provided for @addressNumberLabel.
  ///
  /// In he, this message translates to:
  /// **'מספר בית / זיהוי הבניין'**
  String get addressNumberLabel;

  /// No description provided for @addressNumberHint.
  ///
  /// In he, this message translates to:
  /// **'למשל: 216 או 216 כניסה א׳'**
  String get addressNumberHint;

  /// No description provided for @addressNumberHelper.
  ///
  /// In he, this message translates to:
  /// **'טקסט חופשי — אפשר לציין גם כניסה לבניין.'**
  String get addressNumberHelper;

  /// No description provided for @addressNumberRequired.
  ///
  /// In he, this message translates to:
  /// **'יש להזין מספר בית'**
  String get addressNumberRequired;

  /// No description provided for @addressPickHint.
  ///
  /// In he, this message translates to:
  /// **'בחרו רחוב ועיר מהרשימה, או הקלידו אותם ידנית.'**
  String get addressPickHint;

  /// Credit for the street list: Israel's Population and Immigration Authority
  ///
  /// In he, this message translates to:
  /// **'מקור הרחובות: רשות האוכלוסין וההגירה · data.gov.il'**
  String get addressSource;

  /// Small tag on the welcome screen shown before accepting the terms
  ///
  /// In he, this message translates to:
  /// **'עוד רגע בבית'**
  String get consentAlmostHome;

  /// No description provided for @consentTitle.
  ///
  /// In he, this message translates to:
  /// **'נעים להכיר,\nנעים להיות שכנים.'**
  String get consentTitle;

  /// No description provided for @consentIntro.
  ///
  /// In he, this message translates to:
  /// **'לפני שנכנסים, מכירים את תנאי השימוש\nואת הדרך שבה מטפלים במידע שלך.'**
  String get consentIntro;

  /// Joins document names: the earlier ones (comma separated) and the last one
  ///
  /// In he, this message translates to:
  /// **'{list} ו{last}'**
  String consentListAnd(String list, String last);

  /// Checkbox label; documents is the list of document names
  ///
  /// In he, this message translates to:
  /// **'קראתי ואני מאשר את {documents}.'**
  String consentAccept(String documents);

  /// No description provided for @consentSaving.
  ///
  /// In he, this message translates to:
  /// **'רגע, שומרים…'**
  String get consentSaving;

  /// No description provided for @consentContinue.
  ///
  /// In he, this message translates to:
  /// **'מסכימים וממשיכים'**
  String get consentContinue;

  /// No description provided for @consentVersion.
  ///
  /// In he, this message translates to:
  /// **'גרסה {version}'**
  String consentVersion(String version);

  /// No description provided for @consentCloseDocument.
  ///
  /// In he, this message translates to:
  /// **'סגירת המסמך'**
  String get consentCloseDocument;

  /// No description provided for @consentBackToApp.
  ///
  /// In he, this message translates to:
  /// **'חזרה ל{app}'**
  String consentBackToApp(String app);

  /// No description provided for @consentTermsTitle.
  ///
  /// In he, this message translates to:
  /// **'תנאי השימוש'**
  String get consentTermsTitle;

  /// No description provided for @consentPrivacyTitle.
  ///
  /// In he, this message translates to:
  /// **'מדיניות הפרטיות'**
  String get consentPrivacyTitle;

  /// No description provided for @consentPrivacySubtitle.
  ///
  /// In he, this message translates to:
  /// **'איך מטפלים במידע שלך'**
  String get consentPrivacySubtitle;

  /// No description provided for @consentTermsSubtitle.
  ///
  /// In he, this message translates to:
  /// **'הכללים לשימוש ב{app}'**
  String consentTermsSubtitle(String app);

  /// No description provided for @startupLoading.
  ///
  /// In he, this message translates to:
  /// **'טוענים את הבניין…'**
  String get startupLoading;

  /// No description provided for @startupErrorTitle.
  ///
  /// In he, this message translates to:
  /// **'משהו השתבש'**
  String get startupErrorTitle;

  /// Headline of the sign-in screen
  ///
  /// In he, this message translates to:
  /// **'בית אחד.\nהרבה שכנים טובים.'**
  String get startupTagline;

  /// No description provided for @startupIntro.
  ///
  /// In he, this message translates to:
  /// **'כל מה שקורה בבניין, במקום אחד פשוט.\nלהתעדכן, לעזור ולנהל את הבית יחד.'**
  String get startupIntro;

  /// No description provided for @startupSigningIn.
  ///
  /// In he, this message translates to:
  /// **'מתחברים…'**
  String get startupSigningIn;

  /// No description provided for @startupSignInGoogle.
  ///
  /// In he, this message translates to:
  /// **'כניסה עם Google'**
  String get startupSignInGoogle;

  /// No description provided for @startupJoinOrCreate.
  ///
  /// In he, this message translates to:
  /// **'מצטרפים עם קוד בניין, או יוצרים בית חדש ב{app}.'**
  String startupJoinOrCreate(String app);

  /// No description provided for @accountSignOut.
  ///
  /// In he, this message translates to:
  /// **'יציאה מהחשבון'**
  String get accountSignOut;

  /// Tooltip of the account menu, and its heading when the resident has no name yet
  ///
  /// In he, this message translates to:
  /// **'החשבון שלי'**
  String get accountMenuTooltip;

  /// No description provided for @accountProfile.
  ///
  /// In he, this message translates to:
  /// **'הפרופיל שלי'**
  String get accountProfile;

  /// Menu item: choose a light or dark look
  ///
  /// In he, this message translates to:
  /// **'מראה: בהיר או כהה'**
  String get accountAppearanceItem;

  /// Menu item for the app's own operators
  ///
  /// In he, this message translates to:
  /// **'ניהול המערכת'**
  String get accountPlatform;

  /// No description provided for @accountProfileIntro.
  ///
  /// In he, this message translates to:
  /// **'ככה השכנים יכירו אותך.'**
  String get accountProfileIntro;

  /// No description provided for @accountNameLabel.
  ///
  /// In he, this message translates to:
  /// **'שם מלא'**
  String get accountNameLabel;

  /// No description provided for @accountNameTooShort.
  ///
  /// In he, this message translates to:
  /// **'יש להזין שם באורך שני תווים לפחות'**
  String get accountNameTooShort;

  /// No description provided for @accountPhoneLabel.
  ///
  /// In he, this message translates to:
  /// **'טלפון נייד (לא חובה)'**
  String get accountPhoneLabel;

  /// No description provided for @accountPhoneInvalid.
  ///
  /// In he, this message translates to:
  /// **'יש להזין מספר נייד ישראלי תקין'**
  String get accountPhoneInvalid;

  /// No description provided for @accountSaving.
  ///
  /// In he, this message translates to:
  /// **'שומר…'**
  String get accountSaving;

  /// No description provided for @accountSaveProfile.
  ///
  /// In he, this message translates to:
  /// **'שמירת פרופיל'**
  String get accountSaveProfile;

  /// No description provided for @accountDelete.
  ///
  /// In he, this message translates to:
  /// **'מחיקת החשבון'**
  String get accountDelete;

  /// No description provided for @accountDeleteNote.
  ///
  /// In he, this message translates to:
  /// **'מוחק את הפרטים, החברות בבניינים והתוכן שכתבת.'**
  String get accountDeleteNote;

  /// Title of the light/dark picker
  ///
  /// In he, this message translates to:
  /// **'מראה'**
  String get accountAppearanceTitle;

  /// No description provided for @accountAppearanceSaved.
  ///
  /// In he, this message translates to:
  /// **'הבחירה נשמרת במכשיר הזה.'**
  String get accountAppearanceSaved;

  /// Appearance option: follow the phone's light/dark setting
  ///
  /// In he, this message translates to:
  /// **'כמו בטלפון'**
  String get accountAppearanceSystem;

  /// No description provided for @accountAppearanceLight.
  ///
  /// In he, this message translates to:
  /// **'בהיר'**
  String get accountAppearanceLight;

  /// No description provided for @accountAppearanceDark.
  ///
  /// In he, this message translates to:
  /// **'כהה'**
  String get accountAppearanceDark;

  /// Very short weekday label on a narrow toggle button; also joined with spaces to list chosen days. Same for the other parkingDayLetter keys
  ///
  /// In he, this message translates to:
  /// **'א׳'**
  String get parkingDayLetterSunday;

  /// No description provided for @parkingDayLetterMonday.
  ///
  /// In he, this message translates to:
  /// **'ב׳'**
  String get parkingDayLetterMonday;

  /// No description provided for @parkingDayLetterTuesday.
  ///
  /// In he, this message translates to:
  /// **'ג׳'**
  String get parkingDayLetterTuesday;

  /// No description provided for @parkingDayLetterWednesday.
  ///
  /// In he, this message translates to:
  /// **'ד׳'**
  String get parkingDayLetterWednesday;

  /// No description provided for @parkingDayLetterThursday.
  ///
  /// In he, this message translates to:
  /// **'ה׳'**
  String get parkingDayLetterThursday;

  /// No description provided for @parkingDayLetterFriday.
  ///
  /// In he, this message translates to:
  /// **'ו׳'**
  String get parkingDayLetterFriday;

  /// No description provided for @parkingDayLetterSaturday.
  ///
  /// In he, this message translates to:
  /// **'ש׳'**
  String get parkingDayLetterSaturday;

  /// Full weekday name, placed inside parkingDayAndTime and parkingDaySemantics. Same for the other parkingDayName keys
  ///
  /// In he, this message translates to:
  /// **'ראשון'**
  String get parkingDayNameSunday;

  /// No description provided for @parkingDayNameMonday.
  ///
  /// In he, this message translates to:
  /// **'שני'**
  String get parkingDayNameMonday;

  /// No description provided for @parkingDayNameTuesday.
  ///
  /// In he, this message translates to:
  /// **'שלישי'**
  String get parkingDayNameTuesday;

  /// No description provided for @parkingDayNameWednesday.
  ///
  /// In he, this message translates to:
  /// **'רביעי'**
  String get parkingDayNameWednesday;

  /// No description provided for @parkingDayNameThursday.
  ///
  /// In he, this message translates to:
  /// **'חמישי'**
  String get parkingDayNameThursday;

  /// No description provided for @parkingDayNameFriday.
  ///
  /// In he, this message translates to:
  /// **'שישי'**
  String get parkingDayNameFriday;

  /// No description provided for @parkingDayNameSaturday.
  ///
  /// In he, this message translates to:
  /// **'שבת'**
  String get parkingDayNameSaturday;

  /// Short date without a year
  ///
  /// In he, this message translates to:
  /// **'{day}.{month}'**
  String parkingDayMonth(int day, int month);

  /// A moment in time, placed inside parkingFromMoment, parkingUntil and parkingSummaryContinuous
  ///
  /// In he, this message translates to:
  /// **'יום {day} {date} בשעה {time}'**
  String parkingDayAndTime(String day, String date, String time);

  /// Screen-reader label of a weekday toggle
  ///
  /// In he, this message translates to:
  /// **'יום {name}'**
  String parkingDaySemantics(String name);

  /// Button that selects all seven weekdays; also the label of a schedule that covers every day
  ///
  /// In he, this message translates to:
  /// **'כל יום'**
  String get parkingEveryDay;

  /// Button that selects the Israeli work week, Sunday to Thursday; also the label of such a schedule
  ///
  /// In he, this message translates to:
  /// **'א׳–ה׳'**
  String get parkingWorkweek;

  /// No description provided for @parkingErrorLabelTaken.
  ///
  /// In he, this message translates to:
  /// **'סימון החניה כבר רשום בבניין. כדאי לבדוק שהסימון נכון.'**
  String get parkingErrorLabelTaken;

  /// No description provided for @parkingErrorOverlap.
  ///
  /// In he, this message translates to:
  /// **'כבר פורסמה זמינות לחניה הזאת בשעות שנבחרו.'**
  String get parkingErrorOverlap;

  /// No description provided for @parkingErrorInvalidRange.
  ///
  /// In he, this message translates to:
  /// **'יש לבחור טווח עתידי תקין של עד 90 יום.'**
  String get parkingErrorInvalidRange;

  /// No description provided for @parkingErrorUnavailable.
  ///
  /// In he, this message translates to:
  /// **'החניה כבר אינה פנויה. הרשימה תתעדכן ואפשר לבחור חניה אחרת.'**
  String get parkingErrorUnavailable;

  /// No description provided for @parkingErrorExpired.
  ///
  /// In he, this message translates to:
  /// **'טווח החניה הזה כבר הסתיים.'**
  String get parkingErrorExpired;

  /// No description provided for @parkingErrorOwnSpace.
  ///
  /// In he, this message translates to:
  /// **'זו חניה של הדירה שלך; אין צורך להזמין אותה.'**
  String get parkingErrorOwnSpace;

  /// No description provided for @parkingErrorHasBooking.
  ///
  /// In he, this message translates to:
  /// **'יש לחניה הזמנה עתידית. מבטלים קודם את השיתוף שהוזמן, ואז אפשר להסיר.'**
  String get parkingErrorHasBooking;

  /// No description provided for @parkingErrorCheckSpaceDetails.
  ///
  /// In he, this message translates to:
  /// **'יש לבדוק את פרטי החניה'**
  String get parkingErrorCheckSpaceDetails;

  /// No description provided for @parkingErrorCheckInput.
  ///
  /// In he, this message translates to:
  /// **'יש לבדוק את הפרטים שהזנת.'**
  String get parkingErrorCheckInput;

  /// No description provided for @parkingErrorPickDay.
  ///
  /// In he, this message translates to:
  /// **'יש לבחור לפחות יום אחד.'**
  String get parkingErrorPickDay;

  /// No description provided for @parkingErrorNoFutureWindow.
  ///
  /// In he, this message translates to:
  /// **'אין מועד עתידי בטווח שבחרת.'**
  String get parkingErrorNoFutureWindow;

  /// No description provided for @parkingRemoveTitle.
  ///
  /// In he, this message translates to:
  /// **'להסיר את חניה {label}?'**
  String parkingRemoveTitle(String label);

  /// No description provided for @parkingRemoveBody.
  ///
  /// In he, this message translates to:
  /// **'זמנים פנויים שפורסמו לחניה יבוטלו. ההיסטוריה נשמרת, ואפשר להוסיף את החניה שוב בהמשך.'**
  String get parkingRemoveBody;

  /// No description provided for @parkingRemoveConfirm.
  ///
  /// In he, this message translates to:
  /// **'הסרת החניה'**
  String get parkingRemoveConfirm;

  /// No description provided for @parkingRemoved.
  ///
  /// In he, this message translates to:
  /// **'החניה הוסרה'**
  String get parkingRemoved;

  /// No description provided for @parkingActionFailed.
  ///
  /// In he, this message translates to:
  /// **'הפעולה נכשלה'**
  String get parkingActionFailed;

  /// No description provided for @parkingActionIncomplete.
  ///
  /// In he, this message translates to:
  /// **'הפעולה לא הושלמה'**
  String get parkingActionIncomplete;

  /// No description provided for @parkingDetailsUpdated.
  ///
  /// In he, this message translates to:
  /// **'פרטי החניה עודכנו'**
  String get parkingDetailsUpdated;

  /// No description provided for @parkingPublished.
  ///
  /// In he, this message translates to:
  /// **'החניה פורסמה לשכנים'**
  String get parkingPublished;

  /// No description provided for @parkingCancelShareTitle.
  ///
  /// In he, this message translates to:
  /// **'לבטל את שיתוף החניה?'**
  String get parkingCancelShareTitle;

  /// No description provided for @parkingCancelBookingTitle.
  ///
  /// In he, this message translates to:
  /// **'לבטל את ההזמנה?'**
  String get parkingCancelBookingTitle;

  /// No description provided for @parkingBookTitle.
  ///
  /// In he, this message translates to:
  /// **'להזמין את חניה {label}?'**
  String parkingBookTitle(String label);

  /// Start and end of an availability window, on two lines
  ///
  /// In he, this message translates to:
  /// **'מ־{from}\nעד {to}'**
  String parkingRangeTwoLines(String from, String to);

  /// Start and end of an availability window, on one line
  ///
  /// In he, this message translates to:
  /// **'מ־{from} עד {to}'**
  String parkingRangeOneLine(String from, String to);

  /// No description provided for @parkingCancelShareBody.
  ///
  /// In he, this message translates to:
  /// **'הפרסום ייסגר. אם החניה כבר הוזמנה, גם ההזמנה תבוטל והמזמין יראה את הביטול.'**
  String get parkingCancelShareBody;

  /// No description provided for @parkingCancelBookingBody.
  ///
  /// In he, this message translates to:
  /// **'החניה תחזור להיות פנויה לשכנים לכל הטווח.'**
  String get parkingCancelBookingBody;

  /// No description provided for @parkingBookBody.
  ///
  /// In he, this message translates to:
  /// **'השיתוף בחינם. כל הטווח יישמר לך מיד, ללא אישור נוסף.'**
  String get parkingBookBody;

  /// No description provided for @parkingCancelConfirm.
  ///
  /// In he, this message translates to:
  /// **'אישור ביטול'**
  String get parkingCancelConfirm;

  /// No description provided for @parkingBookConfirm.
  ///
  /// In he, this message translates to:
  /// **'הזמנה בחינם'**
  String get parkingBookConfirm;

  /// No description provided for @parkingCancelSaved.
  ///
  /// In he, this message translates to:
  /// **'הביטול נשמר'**
  String get parkingCancelSaved;

  /// No description provided for @parkingBooked.
  ///
  /// In he, this message translates to:
  /// **'החניה הוזמנה עבורך'**
  String get parkingBooked;

  /// Small line above the parking screen's title
  ///
  /// In he, this message translates to:
  /// **'מפנים מקום לשכנים'**
  String get parkingEyebrow;

  /// No description provided for @parkingTitle.
  ///
  /// In he, this message translates to:
  /// **'החניון שלנו'**
  String get parkingTitle;

  /// No description provided for @parkingIntro.
  ///
  /// In he, this message translates to:
  /// **'חניה פנויה אצלך? לשכן זה יכול לעשות את היום.'**
  String get parkingIntro;

  /// Main button of the parking screen and title of the sharing form. parkingEmptyOursBody quotes it
  ///
  /// In he, this message translates to:
  /// **'שיתוף החניה שלי'**
  String get parkingShareMine;

  /// Filter chip: parking spaces free to book
  ///
  /// In he, this message translates to:
  /// **'פנויות'**
  String get parkingSectionAvailable;

  /// Filter chip: the parking spaces of the resident's apartment
  ///
  /// In he, this message translates to:
  /// **'החניות שלנו'**
  String get parkingSectionOurs;

  /// No description provided for @parkingSectionMyBookings.
  ///
  /// In he, this message translates to:
  /// **'ההזמנות שלי'**
  String get parkingSectionMyBookings;

  /// No description provided for @parkingSectionHistory.
  ///
  /// In he, this message translates to:
  /// **'היסטוריה'**
  String get parkingSectionHistory;

  /// Line under a parking space's name: whose space it is
  ///
  /// In he, this message translates to:
  /// **'של דירה {apartment}'**
  String parkingOfApartment(String apartment);

  /// No description provided for @parkingApartment.
  ///
  /// In he, this message translates to:
  /// **'דירה {apartment}'**
  String parkingApartment(String apartment);

  /// No description provided for @parkingOurSpace.
  ///
  /// In he, this message translates to:
  /// **'החניה שלנו'**
  String get parkingOurSpace;

  /// No description provided for @parkingShareFreeTime.
  ///
  /// In he, this message translates to:
  /// **'שיתוף זמן פנוי'**
  String get parkingShareFreeTime;

  /// No description provided for @parkingEditDetails.
  ///
  /// In he, this message translates to:
  /// **'עריכת פרטים'**
  String get parkingEditDetails;

  /// No description provided for @parkingRemove.
  ///
  /// In he, this message translates to:
  /// **'הסרה'**
  String get parkingRemove;

  /// No description provided for @parkingSharedTimesTitle.
  ///
  /// In he, this message translates to:
  /// **'הזמנים ששיתפנו'**
  String get parkingSharedTimesTitle;

  /// No description provided for @parkingEmptyAvailableTitle.
  ///
  /// In he, this message translates to:
  /// **'עדיין אין חניות פנויות'**
  String get parkingEmptyAvailableTitle;

  /// No description provided for @parkingEmptyAvailableBody.
  ///
  /// In he, this message translates to:
  /// **'כששכן ישתף חניה, אפשר יהיה להזמין אותה כאן.'**
  String get parkingEmptyAvailableBody;

  /// No description provided for @parkingEmptyOursTitle.
  ///
  /// In he, this message translates to:
  /// **'החניות של הבית, במקום אחד'**
  String get parkingEmptyOursTitle;

  /// No description provided for @parkingEmptyOursBody.
  ///
  /// In he, this message translates to:
  /// **'לוחצים ״שיתוף החניה שלי״, בוחרים מתי היא פנויה, וזהו. החניה נשמרת לכל בני הבית.'**
  String get parkingEmptyOursBody;

  /// No description provided for @parkingEmptyBookingsTitle.
  ///
  /// In he, this message translates to:
  /// **'עוד אין לך הזמנות'**
  String get parkingEmptyBookingsTitle;

  /// No description provided for @parkingEmptyBookingsBody.
  ///
  /// In he, this message translates to:
  /// **'חניה שהזמנת תופיע כאן עם השעות והמיקום.'**
  String get parkingEmptyBookingsBody;

  /// No description provided for @parkingEmptyHistoryTitle.
  ///
  /// In he, this message translates to:
  /// **'עוד אין היסטוריה'**
  String get parkingEmptyHistoryTitle;

  /// No description provided for @parkingEmptyHistoryBody.
  ///
  /// In he, this message translates to:
  /// **'שיתופים והזמנות שהסתיימו או בוטלו יופיעו כאן.'**
  String get parkingEmptyHistoryBody;

  /// Status of a shared parking space: someone booked it
  ///
  /// In he, this message translates to:
  /// **'הוזמנה'**
  String get parkingStatusBooked;

  /// No description provided for @parkingStatusBookedBy.
  ///
  /// In he, this message translates to:
  /// **'הוזמנה · {name}'**
  String parkingStatusBookedBy(String name);

  /// No description provided for @parkingStatusBookingCancelled.
  ///
  /// In he, this message translates to:
  /// **'ההזמנה בוטלה'**
  String get parkingStatusBookingCancelled;

  /// No description provided for @parkingStatusBookingCancelledBy.
  ///
  /// In he, this message translates to:
  /// **'ההזמנה בוטלה · {name}'**
  String parkingStatusBookingCancelledBy(String name);

  /// No description provided for @parkingStatusShareCancelled.
  ///
  /// In he, this message translates to:
  /// **'השיתוף בוטל'**
  String get parkingStatusShareCancelled;

  /// No description provided for @parkingStatusNotBooked.
  ///
  /// In he, this message translates to:
  /// **'לא הוזמנה'**
  String get parkingStatusNotBooked;

  /// No description provided for @parkingStatusBookedForYou.
  ///
  /// In he, this message translates to:
  /// **'מוזמנת עבורך'**
  String get parkingStatusBookedForYou;

  /// No description provided for @parkingStatusCancelledAvailable.
  ///
  /// In he, this message translates to:
  /// **'ההזמנה בוטלה · החניה פנויה'**
  String get parkingStatusCancelledAvailable;

  /// Tag on an available parking space: sharing costs nothing
  ///
  /// In he, this message translates to:
  /// **'שיתוף בחינם'**
  String get parkingStatusFreeShare;

  /// A parking space with its number or marking
  ///
  /// In he, this message translates to:
  /// **'חניה {label}'**
  String parkingSpaceName(String label);

  /// Line under a parking space's name, with the garage level
  ///
  /// In he, this message translates to:
  /// **'{subtitle} · מפלס {level}'**
  String parkingSubtitleWithLevel(String subtitle, String level);

  /// No description provided for @parkingBookWholeRange.
  ///
  /// In he, this message translates to:
  /// **'הזמנה לכל הטווח'**
  String get parkingBookWholeRange;

  /// No description provided for @parkingCancelShare.
  ///
  /// In he, this message translates to:
  /// **'ביטול השיתוף'**
  String get parkingCancelShare;

  /// No description provided for @parkingCancelBooking.
  ///
  /// In he, this message translates to:
  /// **'ביטול ההזמנה'**
  String get parkingCancelBooking;

  /// No description provided for @parkingDetailsTitle.
  ///
  /// In he, this message translates to:
  /// **'פרטי חניה {label}'**
  String parkingDetailsTitle(String label);

  /// No description provided for @parkingDetailsIntro.
  ///
  /// In he, this message translates to:
  /// **'החניה שייכת לדירה {apartment}. כל בני הבית יכולים לשתף אותה.'**
  String parkingDetailsIntro(String apartment);

  /// No description provided for @parkingShareIntro.
  ///
  /// In he, this message translates to:
  /// **'שלושה צעדים קצרים, ושכן יוכל להזמין בלחיצה.'**
  String get parkingShareIntro;

  /// No description provided for @parkingLabelOrMarkingField.
  ///
  /// In he, this message translates to:
  /// **'מספר או סימון החניה'**
  String get parkingLabelOrMarkingField;

  /// No description provided for @parkingLabelHint.
  ///
  /// In he, this message translates to:
  /// **'למשל 42 או א׳־12'**
  String get parkingLabelHint;

  /// No description provided for @parkingLabelOrMarkingRequired.
  ///
  /// In he, this message translates to:
  /// **'יש להזין סימון חניה'**
  String get parkingLabelOrMarkingRequired;

  /// No description provided for @parkingLevelOptionalField.
  ///
  /// In he, this message translates to:
  /// **'מפלס (לא חובה)'**
  String get parkingLevelOptionalField;

  /// No description provided for @parkingLevelHint.
  ///
  /// In he, this message translates to:
  /// **'למשל ‎-1'**
  String get parkingLevelHint;

  /// No description provided for @parkingFindItOptionalField.
  ///
  /// In he, this message translates to:
  /// **'איך מוצאים אותה? (לא חובה)'**
  String get parkingFindItOptionalField;

  /// No description provided for @parkingFindItHint.
  ///
  /// In he, this message translates to:
  /// **'למשל ליד המעלית'**
  String get parkingFindItHint;

  /// No description provided for @parkingStepWhich.
  ///
  /// In he, this message translates to:
  /// **'איזו חניה?'**
  String get parkingStepWhich;

  /// No description provided for @parkingOtherSpace.
  ///
  /// In he, this message translates to:
  /// **'חניה אחרת'**
  String get parkingOtherSpace;

  /// No description provided for @parkingNumberField.
  ///
  /// In he, this message translates to:
  /// **'מספר החניה'**
  String get parkingNumberField;

  /// No description provided for @parkingNumberRequired.
  ///
  /// In he, this message translates to:
  /// **'יש להזין את מספר החניה'**
  String get parkingNumberRequired;

  /// No description provided for @parkingSavedForApartment.
  ///
  /// In he, this message translates to:
  /// **'נשמור אותה לדירה {apartment}, ובפעם הבאה רק בוחרים מתי.'**
  String parkingSavedForApartment(String apartment);

  /// No description provided for @parkingStepWhen.
  ///
  /// In he, this message translates to:
  /// **'מתי היא פנויה?'**
  String get parkingStepWhen;

  /// Choice: the space is free for one continuous stretch, possibly several days
  ///
  /// In he, this message translates to:
  /// **'ברצף'**
  String get parkingModeContinuous;

  /// No description provided for @parkingModeContinuousTooltip.
  ///
  /// In he, this message translates to:
  /// **'למשל: נוסע, פנויה מחמישי עד שלישי'**
  String get parkingModeContinuousTooltip;

  /// Choice: the space is free at the same hours on chosen weekdays
  ///
  /// In he, this message translates to:
  /// **'בימים קבועים'**
  String get parkingModeRegular;

  /// No description provided for @parkingModeRegularTooltip.
  ///
  /// In he, this message translates to:
  /// **'למשל: בעבודה א׳–ה׳ 7:00–14:00'**
  String get parkingModeRegularTooltip;

  /// Button showing when the availability starts
  ///
  /// In he, this message translates to:
  /// **'מ{when}'**
  String parkingFromMoment(String when);

  /// Button showing when the availability ends: a day and time, or only a time
  ///
  /// In he, this message translates to:
  /// **'עד {when}'**
  String parkingUntil(String when);

  /// Button showing the daily start time
  ///
  /// In he, this message translates to:
  /// **'מ־{time}'**
  String parkingFromClock(String time);

  /// No description provided for @parkingWhichDays.
  ///
  /// In he, this message translates to:
  /// **'באילו ימים?'**
  String get parkingWhichDays;

  /// No description provided for @parkingWhichHours.
  ///
  /// In he, this message translates to:
  /// **'באילו שעות?'**
  String get parkingWhichHours;

  /// No description provided for @parkingHowLong.
  ///
  /// In he, this message translates to:
  /// **'לכמה זמן?'**
  String get parkingHowLong;

  /// Choice of how long a regular schedule runs: one week
  ///
  /// In he, this message translates to:
  /// **'השבוע'**
  String get parkingWeeksOne;

  /// No description provided for @parkingWeeksTwo.
  ///
  /// In he, this message translates to:
  /// **'שבועיים'**
  String get parkingWeeksTwo;

  /// No description provided for @parkingWeeksFour.
  ///
  /// In he, this message translates to:
  /// **'חודש'**
  String get parkingWeeksFour;

  /// No description provided for @parkingStepWhere.
  ///
  /// In he, this message translates to:
  /// **'איפה היא? (לא חובה)'**
  String get parkingStepWhere;

  /// Field label: the level (floor) of the garage
  ///
  /// In he, this message translates to:
  /// **'מפלס'**
  String get parkingLevelField;

  /// No description provided for @parkingNotesField.
  ///
  /// In he, this message translates to:
  /// **'הערות לשכנים'**
  String get parkingNotesField;

  /// No description provided for @parkingNotesHint.
  ///
  /// In he, this message translates to:
  /// **'למשל: שורה ג׳, ליד המעלית'**
  String get parkingNotesHint;

  /// Summary of a continuous availability; from and to come from parkingDayAndTime
  ///
  /// In he, this message translates to:
  /// **'פנויה מ{from} עד {to}.'**
  String parkingSummaryContinuous(String from, String to);

  /// Summary of a regular schedule. days is parkingSummaryEveryDay or parkingSummaryDays, period is one of parkingSummaryPeriod*, count is the number of resulting time windows
  ///
  /// In he, this message translates to:
  /// **'פנויה ב{days}, בין {from} ל־{to}, {period} ({count, plural, =1{פעם אחת} other{{count} פעמים}}).'**
  String parkingSummaryRegular(
    String days,
    String from,
    String to,
    String period,
    int count,
  );

  /// Inside parkingSummaryRegular: all seven days
  ///
  /// In he, this message translates to:
  /// **'כל יום'**
  String get parkingSummaryEveryDay;

  /// Inside parkingSummaryRegular: the chosen weekdays
  ///
  /// In he, this message translates to:
  /// **'ימים {days}'**
  String parkingSummaryDays(String days);

  /// Inside parkingSummaryRegular: the schedule runs this week only
  ///
  /// In he, this message translates to:
  /// **'השבוע'**
  String get parkingSummaryPeriodOne;

  /// No description provided for @parkingSummaryPeriodTwo.
  ///
  /// In he, this message translates to:
  /// **'במשך שבועיים'**
  String get parkingSummaryPeriodTwo;

  /// No description provided for @parkingSummaryPeriodFour.
  ///
  /// In he, this message translates to:
  /// **'במשך חודש'**
  String get parkingSummaryPeriodFour;

  /// Start of the summary before the space has a number
  ///
  /// In he, this message translates to:
  /// **'החניה'**
  String get parkingSummaryTheSpace;

  /// Summary panel before publishing. space is parkingSummaryTheSpace or parkingSpaceName, summary is parkingSummaryContinuous or parkingSummaryRegular
  ///
  /// In he, this message translates to:
  /// **'{space}: {summary}\nבחינם, וכל שכן יכול להזמין בלחיצה.'**
  String parkingSummaryLine(String space, String summary);

  /// No description provided for @parkingSaveDetails.
  ///
  /// In he, this message translates to:
  /// **'שמירת הפרטים'**
  String get parkingSaveDetails;

  /// No description provided for @parkingPublish.
  ///
  /// In he, this message translates to:
  /// **'פרסום לשכנים'**
  String get parkingPublish;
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
