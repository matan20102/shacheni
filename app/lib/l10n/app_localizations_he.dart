// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hebrew (`he`).
class AppLocalizationsHe extends AppLocalizations {
  AppLocalizationsHe([String locale = 'he']) : super(locale);

  @override
  String get tabHome => 'הבית שלי';

  @override
  String get tabBoard => 'לוח הבניין';

  @override
  String get tabParking => 'חניה';

  @override
  String get tabCommittee => 'ועד בית';

  @override
  String get inviteQrLabel => 'קוד QR להצטרפות לבניין';

  @override
  String get inviteQrTitle => 'הזמנה בסריקה';

  @override
  String get inviteQrExplain =>
      'שכנים שסורקים את הקוד מגיעים ישר לבקשת הצטרפות. הגישה נפתחת רק אחרי אישור.';

  @override
  String get invitePosterOpen => 'מודעה ללוח בלובי';

  @override
  String get inviteCopyLink => 'העתקת הקישור';

  @override
  String get inviteLinkCopied => 'הקישור הועתק';

  @override
  String get invitePosterGreeting => 'שכנים יקרים';

  @override
  String invitePosterBody(String building, String app) {
    return 'הצטרפו ל״$building״ ב$app: לוח הבניין, בקשות בין שכנים ושיתוף חניות.';
  }

  @override
  String get invitePosterScan => 'סורקים במצלמה של הטלפון ושולחים בקשת הצטרפות';

  @override
  String get invitePosterOrCode => 'או מזינים באפליקציה את קוד הבניין';

  @override
  String get commonCancel => 'ביטול';

  @override
  String get commonRetry => 'ניסיון נוסף';

  @override
  String get commonBack => 'חזרה';

  @override
  String get commonSaving => 'שומרים…';

  @override
  String get commonMe => 'אני';

  @override
  String get commonDesignPreviewOnly => 'תצוגת עיצוב בלבד';

  @override
  String get commonNoPermission => 'אין הרשאה';

  @override
  String get commonNoBuildingAccess => 'אין גישה לבניין';

  @override
  String get appName => 'נייבור';

  @override
  String get languageItem => 'שפה · Language';

  @override
  String get languageTitle => 'שפה';

  @override
  String get languageHebrew => 'עברית';

  @override
  String get languageEnglish => 'English';

  @override
  String get committeeMonthlyFeeTitle => 'דמי ועד';

  @override
  String get inquiryCommitteeName => 'הוועד';

  @override
  String shellApartment(String apartment) {
    return 'דירה $apartment';
  }

  @override
  String get shellDevPreviewTag => 'תצוגת פיתוח מקומית';

  @override
  String get shellWelcomeTitle => 'בית אחד.\nהרבה שכנים טובים.';

  @override
  String get shellWelcomeText =>
      'כל מה שקורה בבניין, במקום אחד פשוט.\nלהתעדכן, לעזור ולנהל את הבית יחד.';

  @override
  String get shellFeatureBoardTitle => 'לוח אחד לכל הבניין';

  @override
  String get shellFeatureBoardText => 'עדכונים קטנים, עזרה גדולה';

  @override
  String get shellFeatureHomeTitle => 'הבית שלך במרכז';

  @override
  String get shellFeatureHomeText => 'מידע ופניות הנוגעים לדירה שלך';

  @override
  String get shellFeatureTogetherTitle => 'מנהלים יחד';

  @override
  String get shellFeatureTogetherText => 'הצטרפות באישור מנהלי הבניין והדירה';

  @override
  String get shellEnterDemo => 'כניסה לבניין לדוגמה';

  @override
  String get shellDemoNote =>
      'נתוני הדגמה בלבד · השינויים נשמרים עד סגירת האפליקציה.\nכניסה עם Google זמינה כרגע בגרסה המחוברת הקיימת.';

  @override
  String get shellBoardLoadFailed =>
      'הבניין מעודכן, אבל לא הצלחנו לטעון את הלוח.';

  @override
  String get shellParkingTitle => 'מקום קטן. עזרה גדולה.';

  @override
  String get shellParkingWhat => 'החניות שהשכנים משתפים';

  @override
  String get shellCommitteeTitle => 'הבית שלנו, בניהול משותף.';

  @override
  String get shellCommitteeWhat => 'דמי הוועד והתשלומים של הבניין';

  @override
  String get shellChooseBuilding => 'בחירת בניין';

  @override
  String get shellMyBuildings => 'הבניינים שלי';

  @override
  String get shellCreateOrJoin => 'יצירה או הצטרפות לבניין';

  @override
  String get shellUpdatesTooltip => 'עדכונים ובקשות';

  @override
  String get shellPendingTitle => 'הבקשה שלך ממתינה לאישור';

  @override
  String get shellNotJoinedTitle => 'עדיין לא הצטרפת לבניין';

  @override
  String shellPendingText(String what) {
    return 'כשמנהל הבניין יאשר את הבקשה, יופיעו כאן $what.';
  }

  @override
  String shellNotJoinedText(String what) {
    return 'רק דיירי הבניין רואים את $what. אפשר להצטרף עם קוד שקיבלת מהשכנים, או ליצור בניין חדש.';
  }

  @override
  String get shellJoinWithCode => 'הצטרפות עם קוד';

  @override
  String get shellCreateBuilding => 'יצירת בניין חדש';

  @override
  String get shellStartHere => 'מתחילים כאן';

  @override
  String get shellJustNow => 'עכשיו';

  @override
  String shellAgoMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'לפני $n דקות',
      two: 'לפני שתי דקות',
      one: 'לפני דקה',
    );
    return '$_temp0';
  }

  @override
  String shellAgoHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'לפני $n שעות',
      two: 'לפני שעתיים',
      one: 'לפני שעה',
    );
    return '$_temp0';
  }

  @override
  String shellAgoDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: 'לפני $n ימים',
      two: 'לפני יומיים',
      one: 'לפני יום',
    );
    return '$_temp0';
  }

  @override
  String shellReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תגובות',
      one: 'תגובה אחת',
    );
    return '$_temp0';
  }

  @override
  String get shellFieldRequired => 'יש למלא את השדה';

  @override
  String get shellApartmentNumberLabel => 'מספר הדירה';

  @override
  String get shellApartmentNumberHint => 'למשל: 12';

  @override
  String get shellApartmentDigitsOnly => 'יש להזין מספר דירה בספרות בלבד';

  @override
  String get boardEyebrow => 'השיחה של הבניין';

  @override
  String get boardSearchTooltip => 'חיפוש ופרסומים קודמים';

  @override
  String get boardNewPost => 'פרסום חדש';

  @override
  String get boardNotResidentWhat => 'הפרסומים של השכנים';

  @override
  String get boardEmptyTitle => 'עוד אין כאן פרסומים';

  @override
  String get boardEmptyText => 'יש משהו לשתף עם השכנים?';

  @override
  String get boardLoadOlder => 'טעינת פרסומים קודמים';

  @override
  String get boardLoadOlderFailed => 'הטעינה נכשלה. אפשר לנסות שוב.';

  @override
  String boardPinnedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count נעוצים',
      one: 'נעוץ',
    );
    return '$_temp0';
  }

  @override
  String get boardAuthorInitialFallback => 'ש';

  @override
  String get boardKindNotice => 'מודעה';

  @override
  String get boardKindRequest => 'בקשת עזרה';

  @override
  String get boardClosedSolved => 'נפתר';

  @override
  String get boardClosedNotRelevant => 'לא רלוונטי';

  @override
  String boardReactionRemove(String emoji) {
    return 'ביטול התגובה $emoji';
  }

  @override
  String boardReactionAdd(String emoji) {
    return 'הוספת תגובה $emoji';
  }

  @override
  String get boardReactionPick => 'הוספת תגובה באימוג׳י';

  @override
  String get boardPostOptions => 'אפשרויות פרסום';

  @override
  String get boardEditPost => 'עריכת פרסום';

  @override
  String get boardReopen => 'פתיחה מחדש';

  @override
  String get boardMarkSolved => 'סימון כנפתר';

  @override
  String get boardMarkNotRelevant => 'לא רלוונטי יותר';

  @override
  String get boardUnpin => 'ביטול נעיצה';

  @override
  String get boardPin => 'נעיצה בלוח';

  @override
  String get boardDeletePost => 'מחיקת פרסום';

  @override
  String get boardReportAndHide => 'דיווח והסתרה';

  @override
  String get boardDeleteConfirmTitle => 'למחוק את הפרסום?';

  @override
  String get boardDeleteConfirmText => 'גם התגובות לפרסום יימחקו.';

  @override
  String get boardDeleteKeep => 'להשאיר';

  @override
  String get boardDeleteConfirm => 'למחוק';

  @override
  String get boardReportTitle => 'לדווח למנהלי הבניין?';

  @override
  String get boardReportExplain =>
      'התוכן יוסתר אצלך, ומנהלי הבניין יחליטו אם להסיר אותו. הכותב לא יראה מי דיווח.';

  @override
  String get boardReportReasonLabel => 'מה הבעיה? (לא חובה)';

  @override
  String get boardReportSent => 'הדיווח נשלח למנהלי הבניין.';

  @override
  String get boardFormEyebrow => 'רק לשכנים בבניין שלך';

  @override
  String get boardFormTitleNew => 'מה תרצה לשתף?';

  @override
  String get boardFormTitleEdit => 'עריכת הפרסום';

  @override
  String get boardFormHintRequest => 'איזו עזרה תשמח לקבל?';

  @override
  String get boardFormHintNotice => 'עדכון קטן, שאלה או משהו טוב שקרה…';

  @override
  String get boardFormEmpty => 'יש לכתוב משהו לפני הפרסום';

  @override
  String get boardPublish => 'פרסום בלוח';

  @override
  String get boardSaveChange => 'שמירת השינוי';

  @override
  String get boardReplyOptions => 'אפשרויות תגובה';

  @override
  String get boardEditReply => 'עריכת תגובה';

  @override
  String get boardDeleteReply => 'מחיקת תגובה';

  @override
  String get boardSave => 'שמירה';

  @override
  String get boardPostUnavailable => 'הפרסום אינו זמין בבניין הנוכחי.';

  @override
  String get boardConversationTitle => 'השיחה על הפרסום';

  @override
  String get boardCloseConversation => 'סגירת שיחה';

  @override
  String get boardNoReplies => 'עוד אין תגובות. אפשר להתחיל את השיחה.';

  @override
  String get boardEdited => 'נערך';

  @override
  String get boardClosedForReplies =>
      'הפרסום סגור לתגובות. הכותב יכול לפתוח אותו מחדש.';

  @override
  String get boardReplyHint => 'כותבים לשכנים…';

  @override
  String get boardSendReply => 'שליחת תגובה';

  @override
  String get boardSearchTitle => 'חיפוש בלוח';

  @override
  String get boardSearchHint => 'מילה מפרסום או מתגובה';

  @override
  String get boardSearchNoPosts => 'עוד אין פרסומים בלוח.';

  @override
  String get boardSearchNoMatches => 'לא נמצאו פרסומים מתאימים.';

  @override
  String get boardSearchMore => 'פרסומים קודמים';

  @override
  String get boardReportsTitle => 'דיווחים על תוכן';

  @override
  String get boardReportsExplain =>
      'שכנים ביקשו לבדוק את התוכן הזה. הכותב אינו רואה מי דיווח.';

  @override
  String boardReportPostBy(String author) {
    return 'פרסום של $author';
  }

  @override
  String boardReportReplyBy(String author) {
    return 'תגובה של $author';
  }

  @override
  String boardReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count דיווחים',
      one: 'דיווח אחד',
    );
    return '$_temp0';
  }

  @override
  String boardReportReason(String reason) {
    return 'סיבה: $reason';
  }

  @override
  String get boardReportRemove => 'הסרת התוכן';

  @override
  String get boardReportKeep => 'התוכן בסדר';

  @override
  String get boardImagesSkipped =>
      'חלק מהתמונות לא נוספו. אפשר לצרף JPG, PNG או WebP עד 2MB.';

  @override
  String get boardImagesOpenFailed =>
      'לא הצלחנו לפתוח את התמונות. אפשר לנסות שוב.';

  @override
  String get boardImageRemove => 'הסרת התמונה';

  @override
  String get boardImagesAdd => 'הוספת תמונות';

  @override
  String get boardImagesAddMore => 'עוד תמונה';

  @override
  String get boardImageCamera => 'צילום תמונה';

  @override
  String boardImagesHint(int max) {
    return 'עד $max תמונות. התמונות יוקטנו לפני השליחה.';
  }

  @override
  String get boardPhotoClose => 'סגירה';

  @override
  String get boardPhotoLabel => 'תמונה מהפרסום';

  @override
  String get boardPhotoFailed => 'טעינת התמונה נכשלה. הקשה לניסיון חוזר';

  @override
  String get boardUnread => 'לא נקרא';

  @override
  String get committeeMonth1 => 'ינואר';

  @override
  String get committeeMonth2 => 'פברואר';

  @override
  String get committeeMonth3 => 'מרץ';

  @override
  String get committeeMonth4 => 'אפריל';

  @override
  String get committeeMonth5 => 'מאי';

  @override
  String get committeeMonth6 => 'יוני';

  @override
  String get committeeMonth7 => 'יולי';

  @override
  String get committeeMonth8 => 'אוגוסט';

  @override
  String get committeeMonth9 => 'ספטמבר';

  @override
  String get committeeMonth10 => 'אוקטובר';

  @override
  String get committeeMonth11 => 'נובמבר';

  @override
  String get committeeMonth12 => 'דצמבר';

  @override
  String get committeeWeekdayMon => 'יום ב׳';

  @override
  String get committeeWeekdayTue => 'יום ג׳';

  @override
  String get committeeWeekdayWed => 'יום ד׳';

  @override
  String get committeeWeekdayThu => 'יום ה׳';

  @override
  String get committeeWeekdayFri => 'יום ו׳';

  @override
  String get committeeWeekdaySat => 'שבת';

  @override
  String get committeeWeekdaySun => 'יום א׳';

  @override
  String committeeDate(String weekday, int day, int month) {
    return '$weekday $day.$month';
  }

  @override
  String committeeTitleWithMonth(String title, String month) {
    return '$title · $month';
  }

  @override
  String get committeeMethodCash => 'מזומן';

  @override
  String get committeeMethodCashInline => 'מזומן';

  @override
  String get committeeLinkFailed => 'לא הצלחנו לפתוח את קישור התשלום.';

  @override
  String get committeeHowPaidTitle => 'איך שילמת?';

  @override
  String committeeHowPaidBody(String charge) {
    return 'הוועד יקבל עדכון ויאשר את התשלום של $charge.';
  }

  @override
  String get committeeReportThanks => 'תודה! הוועד יאשר את התשלום.';

  @override
  String get committeeNotSaved => 'לא נשמר';

  @override
  String committeeCancelTitle(String charge) {
    return 'לבטל את $charge?';
  }

  @override
  String get committeeCancelBody =>
      'החיוב ייעלם מהדף של כל הדיירים. תשלומים שכבר סומנו נשמרים ברישום.';

  @override
  String get committeeCancelCharge => 'ביטול החיוב';

  @override
  String get committeeChargeCancelled => 'החיוב בוטל';

  @override
  String get committeeNotCancelled => 'לא בוטל';

  @override
  String get committeeEyebrow => 'הבית שלנו, בניהול משותף';

  @override
  String get committeeHeading => 'ועד הבית';

  @override
  String get committeeIntro => 'כל התשלומים של הבניין, במקום אחד.';

  @override
  String committeeMembersLine(String names) {
    return 'הוועד: $names';
  }

  @override
  String get committeeNewCharge => 'חיוב חדש';

  @override
  String get committeeFeeAndPayment => 'דמי ועד ותשלום';

  @override
  String get committeeLoading => 'טוענים את דף הוועד…';

  @override
  String get committeeEmptyTitleCommittee => 'מתחילים בדמי הוועד';

  @override
  String get committeeEmptyTitleResident => 'אין כרגע תשלומים לוועד';

  @override
  String get committeeEmptyTextCommittee =>
      'קובעים סכום חודשי ומדביקים קישור bit או PayBox. כל חודש ייפתח חיוב חדש לבד, וכל דייר יוכל לשלם בלחיצה.';

  @override
  String get committeeEmptyTextResident =>
      'כשהוועד יפתח חיוב, למשל דמי ועד או תיקון, הוא יופיע כאן עם כפתור תשלום.';

  @override
  String get committeeSectionToPay => 'לתשלום';

  @override
  String get committeeSectionPaid => 'שולם';

  @override
  String committeeDueBy(String date) {
    return 'לתשלום עד $date';
  }

  @override
  String get committeeAwaitingConfirm => 'ממתין לאישור הוועד';

  @override
  String get committeeOverdue => 'עבר מועד התשלום';

  @override
  String committeePaidCount(int paid, int total) {
    return '$paid מתוך $total דירות שילמו';
  }

  @override
  String committeePayWith(String method) {
    return 'תשלום ב־$method';
  }

  @override
  String get committeeIPaid => 'שילמתי';

  @override
  String get committeeCashAllowed => 'אפשר לשלם לוועד במזומן.';

  @override
  String committeeCashNote(String note) {
    return 'מזומן: $note';
  }

  @override
  String get committeeWhoPaid => 'מי שילם';

  @override
  String committeeWhoPaidWaiting(int n) {
    return 'מי שילם · $n ממתינים לאישור';
  }

  @override
  String get committeeChargePublished => 'החיוב פורסם לדיירים';

  @override
  String get committeeChargeIntro =>
      'למשל תיקון דלת הכניסה. כל דירה תראה את החיוב עם כפתור תשלום.';

  @override
  String get committeeChargeTitleLabel => 'על מה משלמים?';

  @override
  String get committeeChargeTitleHint => 'למשל תיקון דלת הכניסה';

  @override
  String get committeeChargeTitleRequired => 'יש לכתוב על מה החיוב';

  @override
  String get committeeChargeAmountLabel => 'סכום לכל דירה';

  @override
  String get committeeChargeAmountInvalid => 'יש להזין סכום בשקלים';

  @override
  String get committeeChargeNotesLabel => 'פרטים לדיירים (לא חובה)';

  @override
  String get committeeChargeNotesHint =>
      'למשל: הצעת מחיר של המנעולן, אפשר לשלם גם במזומן';

  @override
  String committeeChargeSummary(String amount, String date) {
    return 'כל דירה תשלם $amount עד $date.';
  }

  @override
  String get committeeChargePublish => 'פרסום החיוב';

  @override
  String committeeLinkInvalid(String name) {
    return 'יש להדביק את קישור $name המלא, שמתחיל ב־https://';
  }

  @override
  String get committeeSettingsSaved => 'ההגדרות נשמרו';

  @override
  String get committeeMonthlyFee => 'דמי ועד חודשיים';

  @override
  String get committeeMonthlyAmountLabel => 'סכום לדירה';

  @override
  String get committeeMonthlyAmountHint => 'ריק = בלי';

  @override
  String get committeeAmountTooHigh => 'סכום גבוה מדי';

  @override
  String get committeeDueDayLabel => 'עד יום בחודש';

  @override
  String get committeeMonthlyExplain =>
      'בכל חודש ייפתח לבד חיוב של דמי ועד לכל דירה.';

  @override
  String get committeeHowToPay => 'איך משלמים לוועד';

  @override
  String get committeeBitLinkLabel => 'קישור לתשלום ב־bit (לא חובה)';

  @override
  String get committeePayboxLinkLabel => 'קישור לקבוצת PayBox (לא חובה)';

  @override
  String get committeeCashLabel => 'מזומן: למי מוסרים? (לא חובה)';

  @override
  String get committeeCashHint => 'למשל: לרונית מדירה 4';

  @override
  String get committeeSave => 'שמירה';

  @override
  String get committeeMembersTitle => 'חברי הוועד';

  @override
  String get committeeMembersExplain =>
      'מנהלי הבניין תמיד בוועד. אפשר לצרף עוד שכנים.';

  @override
  String committeeApartment(String apartment) {
    return 'דירה $apartment';
  }

  @override
  String committeeApartmentAdmin(String apartment) {
    return 'דירה $apartment · מנהל/ת הבניין';
  }

  @override
  String get committeeStatusPaid => 'שולם';

  @override
  String committeeStatusPaidWith(String method) {
    return 'שולם ב־$method';
  }

  @override
  String get committeeStatusReported => 'הדייר סימן ששילם. מאשרים?';

  @override
  String committeeStatusReportedWith(String method) {
    return 'הדייר סימן ששילם ב־$method. מאשרים?';
  }

  @override
  String get committeeStatusUnpaid => 'עוד לא שולם';

  @override
  String committeePaymentsSummary(String amount, int paid, int total) {
    return '$amount לדירה · $paid מתוך $total שילמו';
  }

  @override
  String get committeePaymentsPrivacy =>
      'רק הוועד רואה את הרשימה הזאת. הדיירים רואים רק את המספר הכולל.';

  @override
  String get committeeSectionWaiting => 'ממתינים לאישור';

  @override
  String get committeeSectionAll => 'כל הדירות';

  @override
  String get committeeErrorAdmin => 'מנהלי הבניין תמיד חברים בוועד.';

  @override
  String get committeeErrorChargeClosed =>
      'החיוב הזה בוטל בינתיים. הרשימה מתעדכנת.';

  @override
  String get committeeErrorInvalid => 'יש לבדוק את הפרטים שהזנת.';

  @override
  String inquiryTimeToday(String clock) {
    return 'היום $clock';
  }

  @override
  String inquiryTimeYesterday(String clock) {
    return 'אתמול $clock';
  }

  @override
  String get inquiryNoneOpen => 'אין פניות שמחכות לטיפול.';

  @override
  String inquiryOpenCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n פניות פתוחות',
      one: '1 פנייה פתוחה',
    );
    return '$_temp0';
  }

  @override
  String get inquiryEntryResident => 'שאלה, בקשה או תלונה? רק הוועד יראה אותה.';

  @override
  String inquiryEntryLabel(String subtitle) {
    return 'פניות לוועד. $subtitle';
  }

  @override
  String inquiryEntryLabelUnread(String subtitle, int n) {
    return 'פניות לוועד. $subtitle $n חדשות.';
  }

  @override
  String get inquiryFromResidents => 'פניות מהדיירים';

  @override
  String get inquiryPrivateTitle => 'פנייה פרטית לוועד';

  @override
  String get inquiryListTitle => 'פניות לוועד';

  @override
  String get inquirySent => 'הפנייה נשלחה לוועד';

  @override
  String get inquiryNew => 'פנייה חדשה';

  @override
  String get inquiryIntroCommittee =>
      'פניות פרטיות שהדיירים שלחו לוועד. רק חברי הוועד רואים אותן, והתשובה נשלחת בשם ״הוועד״.';

  @override
  String get inquiryIntroResident =>
      'הפנייה נשלחת רק לוועד, ולא מופיעה בלוח. אפשר להמשיך לכתוב באותה פנייה עד שהעניין נסגר.';

  @override
  String get inquiryListLoading => 'טוענים את הפניות…';

  @override
  String get inquiryEmptyTitleCommittee => 'אין עדיין פניות';

  @override
  String get inquiryEmptyTitleResident => 'עוד לא פנית לוועד';

  @override
  String get inquiryEmptyTextCommittee =>
      'כשדייר ישלח פנייה פרטית, היא תופיע כאן.';

  @override
  String get inquiryEmptyTextResident =>
      'למשל תקלה בבניין, בקשה, או משהו שלא נעים לכתוב בלוח.';

  @override
  String get inquirySectionWaiting => 'מחכות לטיפול';

  @override
  String get inquirySectionOpen => 'פתוחות';

  @override
  String get inquirySectionHandled => 'טופלו';

  @override
  String get inquiryYours => 'הפנייה שלך';

  @override
  String inquiryAuthorLine(String author, String apartment) {
    return '$author · דירה $apartment';
  }

  @override
  String get inquiryNewMessage => 'הודעה חדשה';

  @override
  String get inquiryHandled => 'טופל';

  @override
  String get inquiryComposerExplain =>
      'רק חברי הוועד יראו את הפנייה. השכנים לא רואים אותה.';

  @override
  String get inquirySubjectLabel => 'נושא';

  @override
  String get inquirySubjectHint => 'למשל: נזילה בחדר המדרגות';

  @override
  String get inquirySubjectRequired => 'יש לכתוב נושא';

  @override
  String get inquiryBodyLabel => 'ההודעה';

  @override
  String get inquiryBodyRequired => 'יש לכתוב הודעה';

  @override
  String get inquirySending => 'שולחים…';

  @override
  String get inquirySendToCommittee => 'שליחה לוועד';

  @override
  String get inquiryMessageSent => 'ההודעה נשלחה';

  @override
  String get inquiryThreadTitle => 'פנייה לוועד';

  @override
  String get inquiryThreadLoading => 'טוענים את הפנייה…';

  @override
  String get inquiryOpen => 'פתוחה';

  @override
  String get inquiryThreadPrivacy => 'רק הוועד רואה את השיחה הזו.';

  @override
  String get inquiryReopened => 'הפנייה נפתחה מחדש';

  @override
  String get inquiryMarkedHandled => 'הפנייה סומנה כטופלה';

  @override
  String get inquiryReopen => 'פתיחה מחדש';

  @override
  String get inquiryMarkHandled => 'סימון ״טופל״';

  @override
  String get inquiryReplyHintCommittee => 'תשובה בשם הוועד…';

  @override
  String get inquiryReplyHintHandled => 'כתיבה תפתח את הפנייה מחדש…';

  @override
  String get inquiryReplyHint => 'הוספת הודעה…';

  @override
  String get inquirySend => 'שליחה';

  @override
  String get inquiryErrorInvalid => 'יש לכתוב נושא והודעה.';

  @override
  String get inquiryErrorTryLater =>
      'נשלחו הרבה פניות היום. אפשר להמשיך באחת הפניות הקיימות או לנסות שוב מחר.';

  @override
  String get errorAccessDenied =>
      'אין הרשאה לפעולה הזאת. יש לבדוק שהחשבון וההרשאות מעודכנים.';

  @override
  String get errorAlreadyApplied => 'כבר קיימת חברות או בקשה לבניין הזה.';

  @override
  String get errorAlreadyMemberOrApplied =>
      'כבר קיימת חברות או בקשה לבניין הזה';

  @override
  String get errorLegalNotAccepted => 'יש לאשר את תנאי השימוש לפני ההמשך.';

  @override
  String get errorRateLimited =>
      'בוצעו יותר מדי ניסיונות. אפשר לנסות שוב מאוחר יותר.';

  @override
  String get errorTryLater =>
      'הבקשה הקודמת לבניין הזה לא אושרה. אפשר לבקש שוב בעוד 24 שעות.';

  @override
  String get errorPostClosed => 'הפרסום נסגר לתגובות.';

  @override
  String get errorPostIsClosed => 'הפרסום סגור';

  @override
  String get errorLastBuildingAdmin =>
      'מנהל הבניין האחרון צריך למנות מחליף או לארכב את הבניין לפני היציאה.';

  @override
  String get errorPhoneInvalid =>
      'יש להזין מספר נייד ישראלי תקין, או להשאיר את השדה ריק.';

  @override
  String get errorPhoneTaken => 'מספר הטלפון כבר משויך לחשבון אחר.';

  @override
  String get errorBuildingNeedsAdmin =>
      'נדרש מנהל בניין מאושר לפני שחזור הבניין.';

  @override
  String get errorMemberIsAdmin =>
      'כדי להסיר מנהל בניין יש להסיר קודם את הרשאת הניהול שלו.';

  @override
  String get errorRemoveAdminFirst => 'יש להסיר קודם את הרשאת ניהול הבניין.';

  @override
  String get errorInvalidArgument => 'יש לבדוק את הפרטים שהזנת.';

  @override
  String get errorInvalidState => 'הבקשה כבר השתנתה. נסה לרענן.';

  @override
  String get errorBuildingExists => 'כבר קיים בניין עם הכתובת והשם האלה.';

  @override
  String get errorActionFailed => 'לא הצלחנו להשלים את הפעולה. אפשר לנסות שוב.';

  @override
  String get errorNoConnection =>
      'לא הצלחנו להתחבר כרגע. בדוק את החיבור ונסה שוב.';

  @override
  String get errorNameLength => 'יש להזין שם באורך 2–100 תווים';

  @override
  String get errorLeaveViaExit => 'כדי לעזוב משתמשים ביציאה מהבניין.';

  @override
  String get errorReplyNotFound => 'התגובה לא נמצאה';

  @override
  String get errorReplyInvalid => 'תגובה לא תקינה';

  @override
  String get errorReasonTooLong => 'הסבר ארוך מדי';

  @override
  String get errorReportOwnContent => 'אי אפשר לדווח על תוכן שכתבת.';

  @override
  String get errorBuildingDetailsInvalid => 'פרטי בניין לא תקינים';

  @override
  String get errorHomeNameTooLong => 'שם הבית ארוך מדי';

  @override
  String get errorApartmentDigitsOnly => 'מספר הדירה חייב להכיל ספרות בלבד';

  @override
  String get errorRequestNotFound => 'הבקשה לא נמצאה';

  @override
  String get errorPhotosInvalid => 'תמונות לא תקינות';

  @override
  String get errorPhotoNotFound => 'התמונה לא נמצאה';

  @override
  String get errorJoinApprovalRequired => 'נדרש אישור הצטרפות';

  @override
  String get errorContentInvalid => 'תוכן לא תקין';

  @override
  String get errorPostNotFound => 'הפרסום לא נמצא';

  @override
  String get errorCannotEdit => 'לא ניתן לערוך';

  @override
  String get errorOnlyAuthorCanChangeStatus => 'רק הכותב יכול לשנות מצב';

  @override
  String get errorAdminPermissionRequired => 'נדרשת הרשאת מנהל';

  @override
  String get errorBuildingCodeInvalid => 'קוד הבניין אינו תקין';

  @override
  String get errorSignInAgain => 'יש להתחבר מחדש';

  @override
  String get platformTitle => 'ניהול המערכת';

  @override
  String get platformSubtitle =>
      'משתמשים, בניינים ובקשות · שינויים נשמרים ביומן';

  @override
  String get platformCrashTestTooltip => 'שליחת דיווח בדיקה לניטור הקריסות';

  @override
  String get platformCrashTestSent =>
      'נשלח דיווח בדיקה. הוא יופיע ב־Sentry תוך דקה.';

  @override
  String get platformCrashTestFailed =>
      'הדיווח לא נשלח. כדאי לבדוק את SENTRY_DSN.';

  @override
  String get platformSearch => 'חיפוש';

  @override
  String get platformNoResults => 'לא נמצאו תוצאות';

  @override
  String get platformPrevious => 'הקודם';

  @override
  String get platformNext => 'הבא';

  @override
  String platformPage(int page) {
    return 'עמוד $page';
  }

  @override
  String get platformPreviewOnly => 'זוהי תצוגת עיצוב בלבד';

  @override
  String get platformSectionUsers => 'משתמשים';

  @override
  String get platformSectionBuildings => 'בניינים';

  @override
  String get platformSectionApplications => 'בקשות';

  @override
  String get platformSectionAudit => 'יומן פעולות';

  @override
  String get platformActionArchive => 'ארכוב בניין';

  @override
  String get platformActionRestore => 'שחזור בניין';

  @override
  String get platformActionApproveBuilding => 'אישור מטעם הבניין';

  @override
  String get platformArchiveExplain =>
      'הבניין ייסגר לפעילות לכל הדיירים וההיסטוריה תישמר.';

  @override
  String get platformRestoreExplain =>
      'הבניין יחזור לפעילות ולהצטרפות עם ההרשאות הקיימות.';

  @override
  String get platformApproveBuildingExplain =>
      'האישור הוא מטעם הבניין. בדירה עם מנהל נדרש גם אישור מנהל הדירה.';

  @override
  String get platformActionReason => 'סיבת הפעולה';

  @override
  String get platformActionReasonRequired => 'יש לציין סיבה קצרה לפעולה';

  @override
  String get platformSaving => 'שומר…';

  @override
  String get platformConfirmAction => 'אישור הפעולה';

  @override
  String get platformFieldPhone => 'טלפון';

  @override
  String get platformFieldActiveBuildings => 'בניינים פעילים';

  @override
  String get platformFieldPermission => 'הרשאה';

  @override
  String get platformRolePlatformAdmin => 'מנהל מערכת';

  @override
  String get platformRoleUser => 'משתמש';

  @override
  String get platformFieldStatus => 'מצב';

  @override
  String get platformStatusArchived => 'בארכיון';

  @override
  String get platformStatusActive => 'פעיל';

  @override
  String get platformStatusInactive => 'לא פעיל';

  @override
  String get platformFieldResidents => 'דיירים';

  @override
  String get platformFieldPendingRequests => 'בקשות ממתינות';

  @override
  String get platformFieldManagement => 'ניהול';

  @override
  String get platformNoBuildingAdmin => 'אין מנהל בניין מאושר';

  @override
  String platformApplicationSubtitle(String building, String apartment) {
    return '$building · דירה $apartment';
  }

  @override
  String get platformFieldBuildingApproval => 'אישור בניין';

  @override
  String get platformFieldApartmentApproval => 'אישור דירה';

  @override
  String get platformApprovalReceived => 'התקבל';

  @override
  String get platformApprovalPending => 'ממתין';

  @override
  String get platformApartmentApprovalNotNeeded => 'דירה חדשה — לא נדרש';

  @override
  String get platformApprovalPendingApartmentAdmin => 'ממתין למנהל הדירה';

  @override
  String get platformFieldBuilding => 'בניין';

  @override
  String get platformFieldReason => 'סיבה';

  @override
  String get platformFieldTime => 'מועד';

  @override
  String get platformFieldTargetId => 'מזהה יעד';

  @override
  String get platformAuditJoin => 'בקשת הצטרפות';

  @override
  String get platformAuditLeave => 'יציאה מבניין';

  @override
  String get platformAuditApproveBuilding => 'אישור הצטרפות מטעם הבניין';

  @override
  String get platformAuditApproveApartment => 'אישור הצטרפות מטעם הדירה';

  @override
  String get platformAuditArchive => 'ארכוב בניין';

  @override
  String get platformAuditProfileUpdated => 'עריכת פרופיל';

  @override
  String get platformAuditBuildingAdminGranted => 'מינוי מנהל בניין';

  @override
  String get platformAuditBuildingAdminRevoked => 'הסרת הרשאת מנהל בניין';

  @override
  String get platformAuditConsoleArchive => 'ארכוב בניין דרך ניהול המערכת';

  @override
  String get platformAuditConsoleRestore => 'שחזור בניין דרך ניהול המערכת';

  @override
  String get platformAuditConsoleApproveBuilding =>
      'אישור הצטרפות דרך ניהול המערכת';

  @override
  String get platformAuditPlatformAdminGranted => 'הענקת הרשאת מנהל מערכת';

  @override
  String get platformAuditApartmentAdminSuccession => 'העברת ניהול דירה';

  @override
  String platformAuditOther(String action) {
    return 'פעולה: $action';
  }

  @override
  String get menuMyBuildings => 'הבניינים שלי';

  @override
  String get menuMyBuildingsExplain =>
      'בוחרים בית, ומקבלים רק את מה ששייך אליו.';

  @override
  String get menuCreateBuilding => 'יצירת בניין חדש';

  @override
  String get menuJoinWithCode => 'הצטרפות עם קוד בניין';

  @override
  String get menuInviteTitle => 'מזמינים את השכנים';

  @override
  String get menuJoinCodeLabel => 'קוד ההצטרפות לבניין';

  @override
  String menuCodeSemantics(String code) {
    return 'קוד הבניין $code';
  }

  @override
  String get menuCodeCopied => 'קוד הבניין הועתק';

  @override
  String get menuCopyCode => 'העתקת קוד';

  @override
  String menuInviteMessage(
    String building,
    String app,
    String link,
    String code,
  ) {
    return 'הצטרפו ל״$building״ ב$app:\n$link\nקוד הבניין: $code';
  }

  @override
  String get menuInviteCopied => 'ההזמנה הועתקה. אפשר להדביק ולשלוח.';

  @override
  String get menuCopyInvite => 'העתקת הזמנה עם קישור';

  @override
  String get menuLobbyQr => 'קוד QR ללובי';

  @override
  String get menuRotateCode => 'החלפת הקוד';

  @override
  String get menuCodeExplainLive =>
      'הקוד מאפשר בקשת הצטרפות; הגישה נפתחת לאחר אישור.';

  @override
  String get menuCodeExplainDemo =>
      'בתצוגה המקומית הקוד עובד באותה הפעלה בלבד.';

  @override
  String get menuArchiveConfirmTitle => 'לארכב את הבניין?';

  @override
  String get menuLeaveConfirmTitle => 'לצאת מהבניין?';

  @override
  String menuArchiveConfirmBody(String building) {
    return 'הפעילות ב־$building תיסגר לכל הדיירים, והצטרפות חדשה תיחסם. המידע וההיסטוריה יישמרו.';
  }

  @override
  String menuLeaveConfirmBody(String building) {
    return 'הגישה שלך ל־$building תיסגר. כדי לחזור תידרש בקשת הצטרפות חדשה ואישור.';
  }

  @override
  String get menuArchiveBuilding => 'ארכוב הבניין';

  @override
  String get menuLeaveBuilding => 'יציאה מהבניין';

  @override
  String get menuActionFailed => 'לא ניתן להשלים את הפעולה';

  @override
  String get menuGotIt => 'הבנתי';

  @override
  String get menuArchived => 'הבניין הועבר לארכיון';

  @override
  String get menuLeft => 'יצאת מהבניין';

  @override
  String get menuRotateConfirmTitle => 'להחליף את קוד ההצטרפות?';

  @override
  String get menuRotateConfirmBody =>
      'הקוד הנוכחי וההזמנות שנשלחו איתו יפסיקו לעבוד. דיירים שכבר הצטרפו לא יושפעו.';

  @override
  String get menuCodeRotated => 'קוד הבניין הוחלף';

  @override
  String get menuDeleteAccountTitle => 'למחוק את החשבון?';

  @override
  String get menuDeleteAccountBody =>
      'השם, הטלפון, החברות בבניינים, הפרסומים והתגובות שלך יימחקו. אי אפשר לשחזר את החשבון לאחר המחיקה.';

  @override
  String get menuDeleteAccount => 'מחיקת החשבון';

  @override
  String get menuDeleteAccountFailed => 'לא ניתן למחוק את החשבון כעת';

  @override
  String get menuHouseholdTitle => 'שם הבית שלכם';

  @override
  String get menuHouseholdExplain =>
      'שם משותף לבני הבית, למשל משפחת כהן. אפשר להשאיר ריק.';

  @override
  String get menuHouseholdLabel => 'שם הבית';

  @override
  String get menuHouseholdSave => 'שמירת שם הבית';

  @override
  String menuCreateEyebrow(String app) {
    return 'בית חדש ב$app';
  }

  @override
  String get menuCreateTitle => 'נעים להכיר, שכנים.';

  @override
  String get menuCreateExplain =>
      'כמה פרטים והבניין מוכן. אין צורך להזין מראש את כל הדירות.';

  @override
  String get menuBuildingNameLabel => 'שם הבניין · לא חובה';

  @override
  String get menuBuildingNameHint => 'אם משאירים ריק, תוצג הכתובת';

  @override
  String get menuHouseholdNameLabel => 'שם הבית שלך · לא חובה';

  @override
  String get menuHouseholdNameHint => 'למשל: משפחת כהן';

  @override
  String get menuFirstAdminTitle => 'אתה המנהל הראשון';

  @override
  String get menuFirstAdminBody =>
      'תקבל הרשאות מנהל בניין, ועד ומנהל הדירה שלך. בהמשך תוכל לצרף מנהלים נוספים.';

  @override
  String get menuCreating => 'יוצרים…';

  @override
  String get menuCreateSubmit => 'יוצרים את הבניין';

  @override
  String get homeEyebrow => 'טוב להיות בבית';

  @override
  String homeGreeting(String name) {
    return 'שלום, $name 👋';
  }

  @override
  String get homeGreetingNeighbor => 'שכן';

  @override
  String get homeTagline => 'הדברים הקטנים שמחברים את הבניין.';

  @override
  String get homeStartTitle => 'מתחילים עם הבניין שלך';

  @override
  String get homeStartExplain => 'אפשר ליצור בניין או להצטרף עם קוד.';

  @override
  String get homeYourHome => 'הבית שלך';

  @override
  String get homeDemoData => 'נתוני הדגמה';

  @override
  String get homeNameHousehold => 'לתת שם לבית';

  @override
  String get homeEditHousehold => 'עריכת שם הבית';

  @override
  String get homeTodayTitle => 'מה עושים היום?';

  @override
  String get homeActionCreate => 'יצירת בניין';

  @override
  String get homeActionCreateSub => 'מתחילים בית חדש';

  @override
  String get homeActionPost => 'לפרסם בלוח';

  @override
  String get homeActionPostSub => 'עדכון או בקשת עזרה';

  @override
  String get homeActionJoin => 'הצטרפות לבניין';

  @override
  String get homeActionJoinSub => 'עם הקוד שקיבלת';

  @override
  String get homeActionBoardSub => 'מה חדש אצל השכנים';

  @override
  String get homeNewsTitle => 'מה חדש בבניין';

  @override
  String get homeAllPosts => 'לכל הפרסומים';

  @override
  String get homeEmptyTitle => 'הלוח שלכם מתחיל כאן';

  @override
  String get homeEmptyText => 'עדכון ראשון הוא דרך טובה להגיד שלום.';

  @override
  String get homePinned => 'נעוץ';

  @override
  String homeOpenConversation(String replies) {
    return '$replies · לפתיחת השיחה';
  }

  @override
  String get homeMeetTitle => 'נעים להכיר';

  @override
  String get homeNeighborsTitle => 'השכנים, קרוב מתמיד';

  @override
  String get homeNeighborsBody =>
      'פניות פרטיות לדירה יתווספו בהמשך.\nהתוכן שלהן יהיה גלוי רק למשתתפים.';

  @override
  String get myHomeNoDebt => 'אין חוב לוועד';

  @override
  String get myHomeStatDue => 'לתשלום לוועד';

  @override
  String get myHomeStatParking => 'חניות פעילות';

  @override
  String get myHomeStatRequests => 'בקשות פתוחות';

  @override
  String get myHomeDueTitle => 'לתשלום לוועד';

  @override
  String get myHomeToCommittee => 'לוועד הבית';

  @override
  String get myHomeChargesFailed => 'לא הצלחנו לטעון את התשלומים.';

  @override
  String get myHomeChargesNone => 'אין תשלומים פתוחים. הכול מסודר.';

  @override
  String myHomeMore(int count) {
    return 'ועוד $count';
  }

  @override
  String get myHomeParkingTitle => 'החניות שלי';

  @override
  String get myHomeToParking => 'לחניה';

  @override
  String get myHomeParkingFailed => 'לא הצלחנו לטעון את החניות.';

  @override
  String get myHomeParkingNone => 'אין כרגע חניה ששיתפת או הזמנת.';

  @override
  String get myHomePostsTitle => 'הפרסומים שלי';

  @override
  String get myHomeNewPost => 'פרסום חדש';

  @override
  String get myHomePostsNone => 'עוד לא פרסמת בלוח. בקשה או עדכון יופיעו כאן.';

  @override
  String get myHomeChargeReported => 'סימנת ששילמת · ממתין לאישור הוועד';

  @override
  String myHomeChargeLate(String date) {
    return 'עבר המועד · $date';
  }

  @override
  String myHomeChargeDue(String date) {
    return 'עד $date';
  }

  @override
  String get myHomeParkingSharedBooked => 'שיתפת · הוזמנה';

  @override
  String myHomeParkingSharedBookedBy(String name) {
    return 'שיתפת · הוזמנה על ידי $name';
  }

  @override
  String get myHomeParkingSharedFree => 'שיתפת · עדיין פנויה';

  @override
  String myHomeParkingBooked(String apartment) {
    return 'הזמנת · של דירה $apartment';
  }

  @override
  String myHomeParkingSpace(String space) {
    return 'חניה $space';
  }

  @override
  String myHomeParkingRange(String from, String to) {
    return '$from עד $to';
  }

  @override
  String get myHomeNow => 'עכשיו';

  @override
  String get myHomePostRequestDone => 'בקשה · טופלה';

  @override
  String get myHomePostRequestOpen => 'בקשה · פתוחה';

  @override
  String get myHomePostUpdate => 'עדכון';

  @override
  String myHomePostReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count תגובות',
      one: 'תגובה אחת',
      zero: 'אין תגובות עדיין',
    );
    return '$_temp0';
  }

  @override
  String get residentsUnavailable => 'הבניין אינו זמין כעת.';

  @override
  String get residentsManageTitle => 'מידע וניהול הבניין';

  @override
  String residentsApartment(String apartment) {
    return 'דירה $apartment';
  }

  @override
  String get residentsRoleBuildingAdmin => 'מנהל בניין';

  @override
  String get residentsRoleResident => 'דייר בבניין';

  @override
  String get residentsRoleApartmentAdmin => 'מנהל הדירה';

  @override
  String get residentsArchiveExplain =>
      'ארכוב סוגר את הבניין לפעילות ולהצטרפות ושומר את ההיסטוריה.';

  @override
  String get residentsDemoteExplain =>
      'אפשר להסיר את הרשאת ניהול הבניין. החברות בבניין נשמרת.';

  @override
  String get residentsPromoteExplain =>
      'מנהל בניין יכול לאשר הצטרפות, למנות מנהלים ולארכב את הבניין.';

  @override
  String get residentsDemote => 'הסרת הרשאת מנהל בניין';

  @override
  String get residentsPromote => 'מינוי למנהל בניין';

  @override
  String get residentsRemove => 'הסרה מהבניין';

  @override
  String residentsRemoveConfirmTitle(String name) {
    return 'להסיר את $name מהבניין?';
  }

  @override
  String residentsPromoteConfirmTitle(String name) {
    return 'למנות את $name למנהל בניין?';
  }

  @override
  String residentsDemoteConfirmTitle(String name) {
    return 'להסיר את הרשאת הניהול של $name?';
  }

  @override
  String get residentsRemoveConfirmBody =>
      'הגישה ללוח, לדיירים ולחניון תיסגר, והזמנות חניה עתידיות יבוטלו. כדי לחזור תידרש בקשת הצטרפות חדשה.';

  @override
  String get residentsRoleConfirmBody =>
      'השינוי נוגע לניהול הבניין. תפקיד מנהל הדירה נשמר.';

  @override
  String get residentsConfirmChange => 'אישור השינוי';

  @override
  String get residentsTitle => 'השכנים בבניין';

  @override
  String get residentsSortedExplain =>
      'מסודרים לפי דירה · מנהל הבית מופיע ראשון';

  @override
  String get residentsAvatarFallback => 'ש';

  @override
  String residentsNameMine(String name) {
    return '$name (אני)';
  }

  @override
  String get residentsEmpty => 'אין כרגע דיירים להצגה.';

  @override
  String get glassLoading => 'טוענים…';

  @override
  String get crashTestMessage =>
      'בדיקת ניטור קריסות מתוך ניהול המערכת (אפשר להתעלם)';

  @override
  String get authBadReturnAddress => 'כתובת החזרה מהכניסה אינה תקינה.';

  @override
  String get joinRequestSent => 'הבקשה נשלחה. נעדכן אותך כשההצטרפות תאושר.';

  @override
  String get joinUpdatesTitle => 'עדכונים ובקשות';

  @override
  String get joinUpdatesIntro =>
      'הגישה לתוכן הבניין נפתחת רק אחרי האישורים הנדרשים.';

  @override
  String get joinUpToDateTitle => 'הכול מעודכן';

  @override
  String get joinUpToDateBody => 'אין כרגע עדכונים חדשים או בקשות.';

  @override
  String get joinAcceptedTitle => 'התקבלת לבניין';

  @override
  String joinAcceptedBody(String building) {
    return 'ההצטרפות ל$building אושרה. ברוכים הבאים!';
  }

  @override
  String get joinOpenBuilding => 'לפתוח את הבניין';

  @override
  String get joinToInquiries => 'לפניות לוועד';

  @override
  String get joinMyRequests => 'בקשות ההצטרפות שלי';

  @override
  String get joinDemoAdminsTag => 'כלי בדיקה · הדמיית מנהלים';

  @override
  String get joinApproveBuilding => 'אישור הצטרפות לבניין';

  @override
  String get joinDemoApproveBuilding => 'הדמיית אישור מנהל הבניין';

  @override
  String get joinApproveApartment => 'אישור הצטרפות לדירה';

  @override
  String get joinDemoApproveApartment => 'הדמיית אישור מנהל הדירה';

  @override
  String get joinWithdraw => 'ביטול הבקשה';

  @override
  String get joinReject => 'דחיית הבקשה';

  @override
  String joinApartmentLabel(String apartment) {
    return 'דירה $apartment';
  }

  @override
  String get joinBuildingAdmin => 'מנהל הבניין';

  @override
  String get joinApartmentAdmin => 'מנהל הדירה';

  @override
  String get joinNewApartmentMine =>
      'דירה חדשה: לאחר אישור הבניין תהיה מנהל הדירה הראשון.';

  @override
  String get joinNewApartmentOther =>
      'דירה חדשה: המצטרף הראשון יהפוך למנהל הדירה.';

  @override
  String get joinApproved => 'אושר';

  @override
  String get joinWaiting => 'ממתין לאישור';

  @override
  String get joinApprovedSwitch =>
      'ההצטרפות אושרה. אפשר לעבור לבניין החדש למעלה.';

  @override
  String joinRejectTitle(String name) {
    return 'לדחות את הבקשה של $name?';
  }

  @override
  String get joinRejectBody =>
      'המבקש יקבל עדכון שהבקשה לא אושרה, ויוכל לשלוח בקשה חדשה.';

  @override
  String joinUpdateQuote(String text) {
    return '״$text״';
  }

  @override
  String get joinUpdateRejectedTitle => 'הבקשה לא אושרה';

  @override
  String joinUpdateRejectedBody(String building) {
    return 'בקשת ההצטרפות ל$building לא אושרה. אפשר לבדוק את הפרטים ולשלוח בקשה חדשה.';
  }

  @override
  String get joinUpdateRemovedTitle => 'החברות בבניין הסתיימה';

  @override
  String joinUpdateRemovedBody(String building) {
    return 'מנהל הבניין הסיר את החברות שלך ב$building.';
  }

  @override
  String get joinUpdateBoardReplyTitle => 'תגובה חדשה לפרסום שלך';

  @override
  String get joinUpdateBoardReportTitle => 'דיווח על תוכן בלוח';

  @override
  String get joinUpdateBoardReportHint =>
      'אפשר לטפל בדיווח ממסך מידע וניהול הבניין.';

  @override
  String get joinUpdateParkingBookedTitle => 'החניה שלכם הוזמנה';

  @override
  String joinUpdateParkingBookedBody(
    String space,
    String when,
    String building,
  ) {
    return 'חניה $space$when · $building';
  }

  @override
  String get joinUpdateParkingBookingCancelledTitle => 'הזמנת חניה בוטלה';

  @override
  String joinUpdateParkingBookingCancelledBody(String space, String when) {
    return 'חניה $space$when חזרה להיות פנויה לשכנים.';
  }

  @override
  String get joinUpdateParkingOfferCancelledTitle => 'שיתוף החניה בוטל';

  @override
  String joinUpdateParkingOfferCancelledBody(String space, String when) {
    return 'חניה $space$when כבר אינה שמורה לך.';
  }

  @override
  String get joinUpdateInquiryTitle => 'פנייה חדשה לוועד';

  @override
  String get joinUpdateInquiryReplyTitle => 'הוועד ענה לפנייה שלך';

  @override
  String get joinUpdateGenericTitle => 'עדכון חדש';

  @override
  String get joinCodeRequired => 'יש להזין את קוד הבניין';

  @override
  String get joinCodeNotFound => 'לא נמצא בניין עם הקוד הזה';

  @override
  String get joinFormEyebrow => 'מצטרפים לשכנים';

  @override
  String get joinFormTitle => 'יש לך מקום כאן.';

  @override
  String get joinFormIntro => 'מזינים את הקוד שקיבלת ממנהל הבניין.';

  @override
  String get joinCodeLabel => 'קוד בניין';

  @override
  String get joinDemoCodeHint =>
      'קוד לבדיקה: NEIGHBOR. בדירות 1, 2 ו־12 יש מנהל דירה.';

  @override
  String get joinCheckCode => 'בדיקת הקוד';

  @override
  String get joinCheckingApartment => 'בודקים את הדירה…';

  @override
  String get joinCheckApartmentAgain => 'בדיקת הדירה מחדש';

  @override
  String get joinExistingHomeTitle => 'מצטרפים לבית קיים';

  @override
  String get joinNewHomeTitle => 'בית חדש בבניין';

  @override
  String get joinNeedsBothApprovals =>
      'הבקשה תועבר לאישור מנהל הבניין ומנהל הבית. נדרשים שני האישורים לפני פתיחת הגישה.';

  @override
  String get joinExistingHomeNote =>
      'הבקשה תועבר לאישור מנהל הבניין. שם הבית הקיים נשמר.';

  @override
  String get joinNewHomeNote =>
      'לאחר אישור מנהל הבניין תהיו מנהלי הבית הראשונים.';

  @override
  String get joinHouseholdLabel => 'שם הבית · לא חובה';

  @override
  String get joinHouseholdHint => 'למשל: משפחת כהן';

  @override
  String get joinFloorLabel => 'קומה · לא חובה';

  @override
  String get joinSubmit => 'שליחת בקשת הצטרפות';

  @override
  String get addressStreetCity => 'רחוב ועיר';

  @override
  String get addressRequired => 'יש להזין כתובת';

  @override
  String get addressTooLong => 'הכתובת ארוכה מדי';

  @override
  String get addressNumberLabel => 'מספר בית / זיהוי הבניין';

  @override
  String get addressNumberHint => 'למשל: 216 או 216 כניסה א׳';

  @override
  String get addressNumberHelper => 'טקסט חופשי — אפשר לציין גם כניסה לבניין.';

  @override
  String get addressNumberRequired => 'יש להזין מספר בית';

  @override
  String get addressPickHint => 'בחרו רחוב ועיר מהרשימה, או הקלידו אותם ידנית.';

  @override
  String get addressSource =>
      'מקור הרחובות: רשות האוכלוסין וההגירה · data.gov.il';

  @override
  String get consentAlmostHome => 'עוד רגע בבית';

  @override
  String get consentTitle => 'נעים להכיר,\nנעים להיות שכנים.';

  @override
  String get consentIntro =>
      'לפני שנכנסים, מכירים את תנאי השימוש\nואת הדרך שבה מטפלים במידע שלך.';

  @override
  String consentListAnd(String list, String last) {
    return '$list ו$last';
  }

  @override
  String consentAccept(String documents) {
    return 'קראתי ואני מאשר את $documents.';
  }

  @override
  String get consentSaving => 'רגע, שומרים…';

  @override
  String get consentContinue => 'מסכימים וממשיכים';

  @override
  String consentVersion(String version) {
    return 'גרסה $version';
  }

  @override
  String get consentCloseDocument => 'סגירת המסמך';

  @override
  String consentBackToApp(String app) {
    return 'חזרה ל$app';
  }

  @override
  String get consentTermsTitle => 'תנאי השימוש';

  @override
  String get consentPrivacyTitle => 'מדיניות הפרטיות';

  @override
  String get consentPrivacySubtitle => 'איך מטפלים במידע שלך';

  @override
  String consentTermsSubtitle(String app) {
    return 'הכללים לשימוש ב$app';
  }

  @override
  String get startupLoading => 'טוענים את הבניין…';

  @override
  String get startupErrorTitle => 'משהו השתבש';

  @override
  String get startupTagline => 'בית אחד.\nהרבה שכנים טובים.';

  @override
  String get startupIntro =>
      'כל מה שקורה בבניין, במקום אחד פשוט.\nלהתעדכן, לעזור ולנהל את הבית יחד.';

  @override
  String get startupSigningIn => 'מתחברים…';

  @override
  String get startupSignInGoogle => 'כניסה עם Google';

  @override
  String startupJoinOrCreate(String app) {
    return 'מצטרפים עם קוד בניין, או יוצרים בית חדש ב$app.';
  }

  @override
  String get accountSignOut => 'יציאה מהחשבון';

  @override
  String get accountMenuTooltip => 'החשבון שלי';

  @override
  String get accountProfile => 'הפרופיל שלי';

  @override
  String get accountAppearanceItem => 'מראה: בהיר או כהה';

  @override
  String get accountPlatform => 'ניהול המערכת';

  @override
  String get accountProfileIntro => 'ככה השכנים יכירו אותך.';

  @override
  String get accountNameLabel => 'שם מלא';

  @override
  String get accountNameTooShort => 'יש להזין שם באורך שני תווים לפחות';

  @override
  String get accountPhoneLabel => 'טלפון נייד (לא חובה)';

  @override
  String get accountPhoneInvalid => 'יש להזין מספר נייד ישראלי תקין';

  @override
  String get accountSaving => 'שומר…';

  @override
  String get accountSaveProfile => 'שמירת פרופיל';

  @override
  String get accountDelete => 'מחיקת החשבון';

  @override
  String get accountDeleteNote =>
      'מוחק את הפרטים, החברות בבניינים והתוכן שכתבת.';

  @override
  String get accountAppearanceTitle => 'מראה';

  @override
  String get accountAppearanceSaved => 'הבחירה נשמרת במכשיר הזה.';

  @override
  String get accountAppearanceSystem => 'כמו בטלפון';

  @override
  String get accountAppearanceLight => 'בהיר';

  @override
  String get accountAppearanceDark => 'כהה';

  @override
  String get parkingDayLetterSunday => 'א׳';

  @override
  String get parkingDayLetterMonday => 'ב׳';

  @override
  String get parkingDayLetterTuesday => 'ג׳';

  @override
  String get parkingDayLetterWednesday => 'ד׳';

  @override
  String get parkingDayLetterThursday => 'ה׳';

  @override
  String get parkingDayLetterFriday => 'ו׳';

  @override
  String get parkingDayLetterSaturday => 'ש׳';

  @override
  String get parkingDayNameSunday => 'ראשון';

  @override
  String get parkingDayNameMonday => 'שני';

  @override
  String get parkingDayNameTuesday => 'שלישי';

  @override
  String get parkingDayNameWednesday => 'רביעי';

  @override
  String get parkingDayNameThursday => 'חמישי';

  @override
  String get parkingDayNameFriday => 'שישי';

  @override
  String get parkingDayNameSaturday => 'שבת';

  @override
  String parkingDayMonth(int day, int month) {
    return '$day.$month';
  }

  @override
  String parkingDayAndTime(String day, String date, String time) {
    return 'יום $day $date בשעה $time';
  }

  @override
  String parkingDaySemantics(String name) {
    return 'יום $name';
  }

  @override
  String get parkingEveryDay => 'כל יום';

  @override
  String get parkingWorkweek => 'א׳–ה׳';

  @override
  String get parkingErrorLabelTaken =>
      'סימון החניה כבר רשום בבניין. כדאי לבדוק שהסימון נכון.';

  @override
  String get parkingErrorOverlap =>
      'כבר פורסמה זמינות לחניה הזאת בשעות שנבחרו.';

  @override
  String get parkingErrorInvalidRange =>
      'יש לבחור טווח עתידי תקין של עד 90 יום.';

  @override
  String get parkingErrorUnavailable =>
      'החניה כבר אינה פנויה. הרשימה תתעדכן ואפשר לבחור חניה אחרת.';

  @override
  String get parkingErrorExpired => 'טווח החניה הזה כבר הסתיים.';

  @override
  String get parkingErrorOwnSpace =>
      'זו חניה של הדירה שלך; אין צורך להזמין אותה.';

  @override
  String get parkingErrorHasBooking =>
      'יש לחניה הזמנה עתידית. מבטלים קודם את השיתוף שהוזמן, ואז אפשר להסיר.';

  @override
  String get parkingErrorCheckSpaceDetails => 'יש לבדוק את פרטי החניה';

  @override
  String get parkingErrorCheckInput => 'יש לבדוק את הפרטים שהזנת.';

  @override
  String get parkingErrorPickDay => 'יש לבחור לפחות יום אחד.';

  @override
  String get parkingErrorNoFutureWindow => 'אין מועד עתידי בטווח שבחרת.';

  @override
  String parkingRemoveTitle(String label) {
    return 'להסיר את חניה $label?';
  }

  @override
  String get parkingRemoveBody =>
      'זמנים פנויים שפורסמו לחניה יבוטלו. ההיסטוריה נשמרת, ואפשר להוסיף את החניה שוב בהמשך.';

  @override
  String get parkingRemoveConfirm => 'הסרת החניה';

  @override
  String get parkingRemoved => 'החניה הוסרה';

  @override
  String get parkingActionFailed => 'הפעולה נכשלה';

  @override
  String get parkingActionIncomplete => 'הפעולה לא הושלמה';

  @override
  String get parkingDetailsUpdated => 'פרטי החניה עודכנו';

  @override
  String get parkingPublished => 'החניה פורסמה לשכנים';

  @override
  String get parkingCancelShareTitle => 'לבטל את שיתוף החניה?';

  @override
  String get parkingCancelBookingTitle => 'לבטל את ההזמנה?';

  @override
  String parkingBookTitle(String label) {
    return 'להזמין את חניה $label?';
  }

  @override
  String parkingRangeTwoLines(String from, String to) {
    return 'מ־$from\nעד $to';
  }

  @override
  String parkingRangeOneLine(String from, String to) {
    return 'מ־$from עד $to';
  }

  @override
  String get parkingCancelShareBody =>
      'הפרסום ייסגר. אם החניה כבר הוזמנה, גם ההזמנה תבוטל והמזמין יראה את הביטול.';

  @override
  String get parkingCancelBookingBody =>
      'החניה תחזור להיות פנויה לשכנים לכל הטווח.';

  @override
  String get parkingBookBody =>
      'השיתוף בחינם. כל הטווח יישמר לך מיד, ללא אישור נוסף.';

  @override
  String get parkingCancelConfirm => 'אישור ביטול';

  @override
  String get parkingBookConfirm => 'הזמנה בחינם';

  @override
  String get parkingCancelSaved => 'הביטול נשמר';

  @override
  String get parkingBooked => 'החניה הוזמנה עבורך';

  @override
  String get parkingEyebrow => 'מפנים מקום לשכנים';

  @override
  String get parkingTitle => 'החניון שלנו';

  @override
  String get parkingIntro => 'חניה פנויה אצלך? לשכן זה יכול לעשות את היום.';

  @override
  String get parkingShareMine => 'שיתוף החניה שלי';

  @override
  String get parkingSectionAvailable => 'פנויות';

  @override
  String get parkingSectionOurs => 'החניות שלנו';

  @override
  String get parkingSectionMyBookings => 'ההזמנות שלי';

  @override
  String get parkingSectionHistory => 'היסטוריה';

  @override
  String parkingOfApartment(String apartment) {
    return 'של דירה $apartment';
  }

  @override
  String parkingApartment(String apartment) {
    return 'דירה $apartment';
  }

  @override
  String get parkingOurSpace => 'החניה שלנו';

  @override
  String get parkingShareFreeTime => 'שיתוף זמן פנוי';

  @override
  String get parkingEditDetails => 'עריכת פרטים';

  @override
  String get parkingRemove => 'הסרה';

  @override
  String get parkingSharedTimesTitle => 'הזמנים ששיתפנו';

  @override
  String get parkingEmptyAvailableTitle => 'עדיין אין חניות פנויות';

  @override
  String get parkingEmptyAvailableBody =>
      'כששכן ישתף חניה, אפשר יהיה להזמין אותה כאן.';

  @override
  String get parkingEmptyOursTitle => 'החניות של הבית, במקום אחד';

  @override
  String get parkingEmptyOursBody =>
      'לוחצים ״שיתוף החניה שלי״, בוחרים מתי היא פנויה, וזהו. החניה נשמרת לכל בני הבית.';

  @override
  String get parkingEmptyBookingsTitle => 'עוד אין לך הזמנות';

  @override
  String get parkingEmptyBookingsBody =>
      'חניה שהזמנת תופיע כאן עם השעות והמיקום.';

  @override
  String get parkingEmptyHistoryTitle => 'עוד אין היסטוריה';

  @override
  String get parkingEmptyHistoryBody =>
      'שיתופים והזמנות שהסתיימו או בוטלו יופיעו כאן.';

  @override
  String get parkingStatusBooked => 'הוזמנה';

  @override
  String parkingStatusBookedBy(String name) {
    return 'הוזמנה · $name';
  }

  @override
  String get parkingStatusBookingCancelled => 'ההזמנה בוטלה';

  @override
  String parkingStatusBookingCancelledBy(String name) {
    return 'ההזמנה בוטלה · $name';
  }

  @override
  String get parkingStatusShareCancelled => 'השיתוף בוטל';

  @override
  String get parkingStatusNotBooked => 'לא הוזמנה';

  @override
  String get parkingStatusBookedForYou => 'מוזמנת עבורך';

  @override
  String get parkingStatusCancelledAvailable => 'ההזמנה בוטלה · החניה פנויה';

  @override
  String get parkingStatusFreeShare => 'שיתוף בחינם';

  @override
  String parkingSpaceName(String label) {
    return 'חניה $label';
  }

  @override
  String parkingSubtitleWithLevel(String subtitle, String level) {
    return '$subtitle · מפלס $level';
  }

  @override
  String get parkingBookWholeRange => 'הזמנה לכל הטווח';

  @override
  String get parkingCancelShare => 'ביטול השיתוף';

  @override
  String get parkingCancelBooking => 'ביטול ההזמנה';

  @override
  String parkingDetailsTitle(String label) {
    return 'פרטי חניה $label';
  }

  @override
  String parkingDetailsIntro(String apartment) {
    return 'החניה שייכת לדירה $apartment. כל בני הבית יכולים לשתף אותה.';
  }

  @override
  String get parkingShareIntro => 'שלושה צעדים קצרים, ושכן יוכל להזמין בלחיצה.';

  @override
  String get parkingLabelOrMarkingField => 'מספר או סימון החניה';

  @override
  String get parkingLabelHint => 'למשל 42 או א׳־12';

  @override
  String get parkingLabelOrMarkingRequired => 'יש להזין סימון חניה';

  @override
  String get parkingLevelOptionalField => 'מפלס (לא חובה)';

  @override
  String get parkingLevelHint => 'למשל ‎-1';

  @override
  String get parkingFindItOptionalField => 'איך מוצאים אותה? (לא חובה)';

  @override
  String get parkingFindItHint => 'למשל ליד המעלית';

  @override
  String get parkingStepWhich => 'איזו חניה?';

  @override
  String get parkingOtherSpace => 'חניה אחרת';

  @override
  String get parkingNumberField => 'מספר החניה';

  @override
  String get parkingNumberRequired => 'יש להזין את מספר החניה';

  @override
  String parkingSavedForApartment(String apartment) {
    return 'נשמור אותה לדירה $apartment, ובפעם הבאה רק בוחרים מתי.';
  }

  @override
  String get parkingStepWhen => 'מתי היא פנויה?';

  @override
  String get parkingModeContinuous => 'ברצף';

  @override
  String get parkingModeContinuousTooltip =>
      'למשל: נוסע, פנויה מחמישי עד שלישי';

  @override
  String get parkingModeRegular => 'בימים קבועים';

  @override
  String get parkingModeRegularTooltip => 'למשל: בעבודה א׳–ה׳ 7:00–14:00';

  @override
  String parkingFromMoment(String when) {
    return 'מ$when';
  }

  @override
  String parkingUntil(String when) {
    return 'עד $when';
  }

  @override
  String parkingFromClock(String time) {
    return 'מ־$time';
  }

  @override
  String get parkingWhichDays => 'באילו ימים?';

  @override
  String get parkingWhichHours => 'באילו שעות?';

  @override
  String get parkingHowLong => 'לכמה זמן?';

  @override
  String get parkingWeeksOne => 'השבוע';

  @override
  String get parkingWeeksTwo => 'שבועיים';

  @override
  String get parkingWeeksFour => 'חודש';

  @override
  String get parkingStepWhere => 'איפה היא? (לא חובה)';

  @override
  String get parkingLevelField => 'מפלס';

  @override
  String get parkingNotesField => 'הערות לשכנים';

  @override
  String get parkingNotesHint => 'למשל: שורה ג׳, ליד המעלית';

  @override
  String parkingSummaryContinuous(String from, String to) {
    return 'פנויה מ$from עד $to.';
  }

  @override
  String parkingSummaryRegular(
    String days,
    String from,
    String to,
    String period,
    int count,
  ) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count פעמים',
      one: 'פעם אחת',
    );
    return 'פנויה ב$days, בין $from ל־$to, $period ($_temp0).';
  }

  @override
  String get parkingSummaryEveryDay => 'כל יום';

  @override
  String parkingSummaryDays(String days) {
    return 'ימים $days';
  }

  @override
  String get parkingSummaryPeriodOne => 'השבוע';

  @override
  String get parkingSummaryPeriodTwo => 'במשך שבועיים';

  @override
  String get parkingSummaryPeriodFour => 'במשך חודש';

  @override
  String get parkingSummaryTheSpace => 'החניה';

  @override
  String parkingSummaryLine(String space, String summary) {
    return '$space: $summary\nבחינם, וכל שכן יכול להזמין בלחיצה.';
  }

  @override
  String get parkingSaveDetails => 'שמירת הפרטים';

  @override
  String get parkingPublish => 'פרסום לשכנים';
}
