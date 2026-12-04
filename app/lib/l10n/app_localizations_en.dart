// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get tabHome => 'My home';

  @override
  String get tabBoard => 'Building board';

  @override
  String get tabParking => 'Parking';

  @override
  String get tabCommittee => 'House committee';

  @override
  String get inviteQrLabel => 'QR code for joining the building';

  @override
  String get inviteQrTitle => 'Invite by scanning';

  @override
  String get inviteQrExplain =>
      'Neighbors who scan the code go straight to a join request. Access opens only after approval.';

  @override
  String get invitePosterOpen => 'Notice for the lobby board';

  @override
  String get inviteCopyLink => 'Copy the link';

  @override
  String get inviteLinkCopied => 'Link copied';

  @override
  String get invitePosterGreeting => 'Dear neighbors';

  @override
  String invitePosterBody(String building, String app) {
    return 'Join \"$building\" on $app: the building board, requests between neighbors and shared parking.';
  }

  @override
  String get invitePosterScan =>
      'Scan with your phone camera and send a join request';

  @override
  String get invitePosterOrCode => 'Or enter the building code in the app';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get commonRetry => 'Try again';

  @override
  String get commonBack => 'Back';

  @override
  String get commonSaving => 'Saving…';

  @override
  String get commonMe => 'Me';

  @override
  String get commonDesignPreviewOnly => 'Design preview only';

  @override
  String get commonNoPermission => 'Not allowed';

  @override
  String get commonNoBuildingAccess => 'No access to this building';
}
