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
}
