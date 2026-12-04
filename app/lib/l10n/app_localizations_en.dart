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

  @override
  String get appName => 'NAYBOR';

  @override
  String get languageItem => 'Language · שפה';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageHebrew => 'עברית';

  @override
  String get languageEnglish => 'English';

  @override
  String get committeeMonthlyFeeTitle => 'Monthly fee';

  @override
  String get inquiryCommitteeName => 'The committee';

  @override
  String shellApartment(String apartment) {
    return 'Apartment $apartment';
  }

  @override
  String get shellDevPreviewTag => 'Local development preview';

  @override
  String get shellWelcomeTitle => 'One home.\nLots of good neighbors.';

  @override
  String get shellWelcomeText =>
      'Everything happening in your building, in one simple place.\nStay up to date, help out and run the building together.';

  @override
  String get shellFeatureBoardTitle => 'One board for the whole building';

  @override
  String get shellFeatureBoardText => 'Small updates, big help';

  @override
  String get shellFeatureHomeTitle => 'Your home at the center';

  @override
  String get shellFeatureHomeText =>
      'Information and inquiries about your apartment';

  @override
  String get shellFeatureTogetherTitle => 'Managing together';

  @override
  String get shellFeatureTogetherText =>
      'Joining is approved by the building and apartment admins';

  @override
  String get shellEnterDemo => 'Enter the sample building';

  @override
  String get shellDemoNote =>
      'Demo data only · changes are kept until you close the app.\nSign-in with Google is currently available in the existing connected version.';

  @override
  String get shellBoardLoadFailed =>
      'The building is up to date, but we couldn\'t load the board.';

  @override
  String get shellParkingTitle => 'A small space. A big help.';

  @override
  String get shellParkingWhat => 'the parking spaces neighbors share';

  @override
  String get shellCommitteeTitle => 'Our building, managed together.';

  @override
  String get shellCommitteeWhat =>
      'the building\'s committee fees and payments';

  @override
  String get shellChooseBuilding => 'Choose a building';

  @override
  String get shellMyBuildings => 'My buildings';

  @override
  String get shellCreateOrJoin => 'Create or join a building';

  @override
  String get shellUpdatesTooltip => 'Updates and requests';

  @override
  String get shellPendingTitle => 'Your join request is waiting for approval';

  @override
  String get shellNotJoinedTitle => 'You haven\'t joined a building yet';

  @override
  String shellPendingText(String what) {
    return 'Once the building admin approves your join request, $what will appear here.';
  }

  @override
  String shellNotJoinedText(String what) {
    return 'Only residents of the building can see $what. You can join with a code from your neighbors, or create a new building.';
  }

  @override
  String get shellJoinWithCode => 'Join with a code';

  @override
  String get shellCreateBuilding => 'Create a new building';

  @override
  String get shellStartHere => 'Start here';

  @override
  String get shellJustNow => 'Just now';

  @override
  String shellAgoMinutes(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String shellAgoHours(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String shellAgoDays(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String shellReplyCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replies',
      one: '1 reply',
    );
    return '$_temp0';
  }

  @override
  String get shellFieldRequired => 'Please fill in this field';

  @override
  String get shellApartmentNumberLabel => 'Apartment number';

  @override
  String get shellApartmentNumberHint => 'For example: 12';

  @override
  String get shellApartmentDigitsOnly =>
      'Enter the apartment number using digits only';

  @override
  String get boardEyebrow => 'The building\'s conversation';

  @override
  String get boardSearchTooltip => 'Search and earlier posts';

  @override
  String get boardNewPost => 'New post';

  @override
  String get boardNotResidentWhat => 'the neighbors\' posts';

  @override
  String get boardEmptyTitle => 'No posts here yet';

  @override
  String get boardEmptyText => 'Have something to share with your neighbors?';

  @override
  String get boardLoadOlder => 'Load earlier posts';

  @override
  String get boardLoadOlderFailed => 'Loading failed. You can try again.';

  @override
  String boardPinnedCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pinned posts',
      one: 'Pinned post',
    );
    return '$_temp0';
  }

  @override
  String get boardAuthorInitialFallback => 'N';

  @override
  String get boardKindNotice => 'Notice';

  @override
  String get boardKindRequest => 'Request';

  @override
  String get boardClosedSolved => 'Solved';

  @override
  String get boardClosedNotRelevant => 'No longer relevant';

  @override
  String boardReactionRemove(String emoji) {
    return 'Remove reaction $emoji';
  }

  @override
  String boardReactionAdd(String emoji) {
    return 'Add reaction $emoji';
  }

  @override
  String get boardReactionPick => 'Add an emoji reaction';

  @override
  String get boardPostOptions => 'Post options';

  @override
  String get boardEditPost => 'Edit post';

  @override
  String get boardReopen => 'Reopen';

  @override
  String get boardMarkSolved => 'Mark as solved';

  @override
  String get boardMarkNotRelevant => 'No longer relevant';

  @override
  String get boardUnpin => 'Unpin';

  @override
  String get boardPin => 'Pin to the board';

  @override
  String get boardDeletePost => 'Delete post';

  @override
  String get boardReportAndHide => 'Report and hide';

  @override
  String get boardDeleteConfirmTitle => 'Delete this post?';

  @override
  String get boardDeleteConfirmText =>
      'The replies to this post will be deleted too.';

  @override
  String get boardDeleteKeep => 'Keep';

  @override
  String get boardDeleteConfirm => 'Delete';

  @override
  String get boardReportTitle => 'Report to the building admins?';

  @override
  String get boardReportExplain =>
      'The content will be hidden for you, and the building admins will decide whether to remove it. The author won\'t see who reported it.';

  @override
  String get boardReportReasonLabel => 'What\'s the problem? (optional)';

  @override
  String get boardReportSent => 'Your report was sent to the building admins.';

  @override
  String get boardFormEyebrow => 'Only for neighbors in your building';

  @override
  String get boardFormTitleNew => 'What would you like to share?';

  @override
  String get boardFormTitleEdit => 'Edit the post';

  @override
  String get boardFormHintRequest => 'What help would you like?';

  @override
  String get boardFormHintNotice =>
      'A quick update, a question or something good that happened…';

  @override
  String get boardFormEmpty => 'Write something before posting';

  @override
  String get boardPublish => 'Post to the board';

  @override
  String get boardSaveChange => 'Save changes';

  @override
  String get boardReplyOptions => 'Reply options';

  @override
  String get boardEditReply => 'Edit reply';

  @override
  String get boardDeleteReply => 'Delete reply';

  @override
  String get boardSave => 'Save';

  @override
  String get boardPostUnavailable =>
      'This post isn\'t available in the current building.';

  @override
  String get boardConversationTitle => 'Conversation about the post';

  @override
  String get boardCloseConversation => 'Close conversation';

  @override
  String get boardNoReplies =>
      'No replies yet. You can start the conversation.';

  @override
  String get boardEdited => 'Edited';

  @override
  String get boardClosedForReplies =>
      'This post is closed for replies. The author can reopen it.';

  @override
  String get boardReplyHint => 'Write to your neighbors…';

  @override
  String get boardSendReply => 'Send reply';

  @override
  String get boardSearchTitle => 'Search the board';

  @override
  String get boardSearchHint => 'A word from a post or a reply';

  @override
  String get boardSearchNoPosts => 'No posts on the board yet.';

  @override
  String get boardSearchNoMatches => 'No matching posts found.';

  @override
  String get boardSearchMore => 'Earlier posts';

  @override
  String get boardReportsTitle => 'Content reports';

  @override
  String get boardReportsExplain =>
      'Neighbors asked for this content to be reviewed. The author can\'t see who reported it.';

  @override
  String boardReportPostBy(String author) {
    return 'Post by $author';
  }

  @override
  String boardReportReplyBy(String author) {
    return 'Reply by $author';
  }

  @override
  String boardReportCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reports',
      one: '1 report',
    );
    return '$_temp0';
  }

  @override
  String boardReportReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get boardReportRemove => 'Remove the content';

  @override
  String get boardReportKeep => 'The content is fine';

  @override
  String get boardImagesSkipped =>
      'Some photos weren\'t added. You can attach JPG, PNG or WebP files up to 2MB.';

  @override
  String get boardImagesOpenFailed =>
      'We couldn\'t open the photos. You can try again.';

  @override
  String get boardImageRemove => 'Remove the photo';

  @override
  String get boardImagesAdd => 'Add photos';

  @override
  String get boardImagesAddMore => 'Another photo';

  @override
  String get boardImageCamera => 'Take a photo';

  @override
  String boardImagesHint(int max) {
    return 'Up to $max photos. Photos are resized before sending.';
  }

  @override
  String get boardPhotoClose => 'Close';

  @override
  String get boardPhotoLabel => 'Photo from the post';

  @override
  String get boardPhotoFailed => 'The photo failed to load. Tap to try again';

  @override
  String get boardUnread => 'Unread';

  @override
  String get committeeMonth1 => 'January';

  @override
  String get committeeMonth2 => 'February';

  @override
  String get committeeMonth3 => 'March';

  @override
  String get committeeMonth4 => 'April';

  @override
  String get committeeMonth5 => 'May';

  @override
  String get committeeMonth6 => 'June';

  @override
  String get committeeMonth7 => 'July';

  @override
  String get committeeMonth8 => 'August';

  @override
  String get committeeMonth9 => 'September';

  @override
  String get committeeMonth10 => 'October';

  @override
  String get committeeMonth11 => 'November';

  @override
  String get committeeMonth12 => 'December';

  @override
  String get committeeWeekdayMon => 'Mon';

  @override
  String get committeeWeekdayTue => 'Tue';

  @override
  String get committeeWeekdayWed => 'Wed';

  @override
  String get committeeWeekdayThu => 'Thu';

  @override
  String get committeeWeekdayFri => 'Fri';

  @override
  String get committeeWeekdaySat => 'Sat';

  @override
  String get committeeWeekdaySun => 'Sun';

  @override
  String committeeDate(String weekday, int day, int month) {
    return '$weekday $month/$day';
  }

  @override
  String committeeTitleWithMonth(String title, String month) {
    return '$title · $month';
  }

  @override
  String get committeeMethodCash => 'Cash';

  @override
  String get committeeMethodCashInline => 'cash';

  @override
  String get committeeLinkFailed => 'We couldn\'t open the payment link.';

  @override
  String get committeeHowPaidTitle => 'How did you pay?';

  @override
  String committeeHowPaidBody(String charge) {
    return 'The committee will be notified and will confirm your payment for $charge.';
  }

  @override
  String get committeeReportThanks =>
      'Thanks! The committee will confirm your payment.';

  @override
  String get committeeNotSaved => 'Not saved';

  @override
  String committeeCancelTitle(String charge) {
    return 'Cancel $charge?';
  }

  @override
  String get committeeCancelBody =>
      'The charge will disappear from every resident\'s page. Payments already marked stay on record.';

  @override
  String get committeeCancelCharge => 'Cancel the charge';

  @override
  String get committeeChargeCancelled => 'Charge canceled';

  @override
  String get committeeNotCancelled => 'Not canceled';

  @override
  String get committeeEyebrow => 'Our home, managed together';

  @override
  String get committeeHeading => 'House committee';

  @override
  String get committeeIntro => 'All the building\'s payments in one place.';

  @override
  String committeeMembersLine(String names) {
    return 'Committee: $names';
  }

  @override
  String get committeeNewCharge => 'New charge';

  @override
  String get committeeFeeAndPayment => 'Monthly fee and payment';

  @override
  String get committeeLoading => 'Loading the committee page…';

  @override
  String get committeeEmptyTitleCommittee => 'Start with the monthly fee';

  @override
  String get committeeEmptyTitleResident =>
      'No payments to the committee right now';

  @override
  String get committeeEmptyTextCommittee =>
      'Set a monthly amount and paste a bit or PayBox link. A new charge opens by itself every month, and every resident can pay with one tap.';

  @override
  String get committeeEmptyTextResident =>
      'When the committee opens a charge, such as the monthly fee or a repair, it will show up here with a pay button.';

  @override
  String get committeeSectionToPay => 'To pay';

  @override
  String get committeeSectionPaid => 'Paid';

  @override
  String committeeDueBy(String date) {
    return 'Due by $date';
  }

  @override
  String get committeeAwaitingConfirm => 'Waiting for the committee to confirm';

  @override
  String get committeeOverdue => 'Payment is overdue';

  @override
  String committeePaidCount(int paid, int total) {
    return '$paid of $total apartments paid';
  }

  @override
  String committeePayWith(String method) {
    return 'Pay with $method';
  }

  @override
  String get committeeIPaid => 'I paid';

  @override
  String get committeeCashAllowed => 'You can pay the committee in cash.';

  @override
  String committeeCashNote(String note) {
    return 'Cash: $note';
  }

  @override
  String get committeeWhoPaid => 'Who paid';

  @override
  String committeeWhoPaidWaiting(int n) {
    return 'Who paid · $n waiting for confirmation';
  }

  @override
  String get committeeChargePublished =>
      'The charge was published to residents';

  @override
  String get committeeChargeIntro =>
      'For example, fixing the front door. Every apartment will see the charge with a pay button.';

  @override
  String get committeeChargeTitleLabel => 'What is the payment for?';

  @override
  String get committeeChargeTitleHint => 'For example, fixing the front door';

  @override
  String get committeeChargeTitleRequired =>
      'Please write what the charge is for';

  @override
  String get committeeChargeAmountLabel => 'Amount per apartment';

  @override
  String get committeeChargeAmountInvalid =>
      'Please enter an amount in shekels';

  @override
  String get committeeChargeNotesLabel => 'Details for residents (optional)';

  @override
  String get committeeChargeNotesHint =>
      'For example: the locksmith\'s quote, cash is fine too';

  @override
  String committeeChargeSummary(String amount, String date) {
    return 'Every apartment will pay $amount by $date.';
  }

  @override
  String get committeeChargePublish => 'Publish the charge';

  @override
  String committeeLinkInvalid(String name) {
    return 'Paste the full $name link, starting with https://';
  }

  @override
  String get committeeSettingsSaved => 'Settings saved';

  @override
  String get committeeMonthlyFee => 'Monthly fee';

  @override
  String get committeeMonthlyAmountLabel => 'Amount per apartment';

  @override
  String get committeeMonthlyAmountHint => 'Empty = none';

  @override
  String get committeeAmountTooHigh => 'Amount is too high';

  @override
  String get committeeDueDayLabel => 'Due by day of month';

  @override
  String get committeeMonthlyExplain =>
      'Every month a monthly fee charge opens by itself for each apartment.';

  @override
  String get committeeHowToPay => 'How to pay the committee';

  @override
  String get committeeBitLinkLabel => 'bit payment link (optional)';

  @override
  String get committeePayboxLinkLabel => 'PayBox group link (optional)';

  @override
  String get committeeCashLabel => 'Cash: who takes it? (optional)';

  @override
  String get committeeCashHint => 'For example: Ronit in apartment 4';

  @override
  String get committeeSave => 'Save';

  @override
  String get committeeMembersTitle => 'Committee members';

  @override
  String get committeeMembersExplain =>
      'Building admins are always on the committee. You can add more neighbors.';

  @override
  String committeeApartment(String apartment) {
    return 'Apartment $apartment';
  }

  @override
  String committeeApartmentAdmin(String apartment) {
    return 'Apartment $apartment · building admin';
  }

  @override
  String get committeeStatusPaid => 'Paid';

  @override
  String committeeStatusPaidWith(String method) {
    return 'Paid with $method';
  }

  @override
  String get committeeStatusReported =>
      'The resident marked this as paid. Confirm?';

  @override
  String committeeStatusReportedWith(String method) {
    return 'The resident marked this as paid with $method. Confirm?';
  }

  @override
  String get committeeStatusUnpaid => 'Not paid yet';

  @override
  String committeePaymentsSummary(String amount, int paid, int total) {
    return '$amount per apartment · $paid of $total paid';
  }

  @override
  String get committeePaymentsPrivacy =>
      'Only the committee sees this list. Residents see only the total.';

  @override
  String get committeeSectionWaiting => 'Waiting for confirmation';

  @override
  String get committeeSectionAll => 'All apartments';

  @override
  String get committeeErrorAdmin =>
      'Building admins are always on the committee.';

  @override
  String get committeeErrorChargeClosed =>
      'This charge was canceled in the meantime. The list is updating.';

  @override
  String get committeeErrorInvalid => 'Please check the details you entered.';

  @override
  String inquiryTimeToday(String clock) {
    return 'Today $clock';
  }

  @override
  String inquiryTimeYesterday(String clock) {
    return 'Yesterday $clock';
  }

  @override
  String get inquiryNoneOpen => 'No inquiries are waiting.';

  @override
  String inquiryOpenCount(int n) {
    String _temp0 = intl.Intl.pluralLogic(
      n,
      locale: localeName,
      other: '$n open inquiries',
      one: '1 open inquiry',
    );
    return '$_temp0';
  }

  @override
  String get inquiryEntryResident =>
      'A question, a request or a complaint? Only the committee will see it.';

  @override
  String inquiryEntryLabel(String subtitle) {
    return 'Inquiries to the committee. $subtitle';
  }

  @override
  String inquiryEntryLabelUnread(String subtitle, int n) {
    return 'Inquiries to the committee. $subtitle $n new.';
  }

  @override
  String get inquiryFromResidents => 'Inquiries from residents';

  @override
  String get inquiryPrivateTitle => 'Private inquiry to the committee';

  @override
  String get inquiryListTitle => 'Inquiries to the committee';

  @override
  String get inquirySent => 'Your inquiry was sent to the committee';

  @override
  String get inquiryNew => 'New inquiry';

  @override
  String get inquiryIntroCommittee =>
      'Private inquiries that residents sent to the committee. Only committee members see them, and the answer is sent as \"The committee\".';

  @override
  String get inquiryIntroResident =>
      'Your inquiry goes only to the committee and doesn\'t appear on the building board. You can keep writing in the same inquiry until the matter is closed.';

  @override
  String get inquiryListLoading => 'Loading inquiries…';

  @override
  String get inquiryEmptyTitleCommittee => 'No inquiries yet';

  @override
  String get inquiryEmptyTitleResident =>
      'You haven\'t written to the committee yet';

  @override
  String get inquiryEmptyTextCommittee =>
      'When a resident sends a private inquiry, it will show up here.';

  @override
  String get inquiryEmptyTextResident =>
      'For example a problem in the building, a request, or something you\'d rather not write on the building board.';

  @override
  String get inquirySectionWaiting => 'Waiting to be handled';

  @override
  String get inquirySectionOpen => 'Open';

  @override
  String get inquirySectionHandled => 'Handled';

  @override
  String get inquiryYours => 'Your inquiry';

  @override
  String inquiryAuthorLine(String author, String apartment) {
    return '$author · apartment $apartment';
  }

  @override
  String get inquiryNewMessage => 'New message';

  @override
  String get inquiryHandled => 'Handled';

  @override
  String get inquiryComposerExplain =>
      'Only committee members will see your inquiry. Your neighbors can\'t see it.';

  @override
  String get inquirySubjectLabel => 'Subject';

  @override
  String get inquirySubjectHint => 'For example: a leak in the stairwell';

  @override
  String get inquirySubjectRequired => 'Please write a subject';

  @override
  String get inquiryBodyLabel => 'Message';

  @override
  String get inquiryBodyRequired => 'Please write a message';

  @override
  String get inquirySending => 'Sending…';

  @override
  String get inquirySendToCommittee => 'Send to the committee';

  @override
  String get inquiryMessageSent => 'Message sent';

  @override
  String get inquiryThreadTitle => 'Inquiry to the committee';

  @override
  String get inquiryThreadLoading => 'Loading the inquiry…';

  @override
  String get inquiryOpen => 'Open';

  @override
  String get inquiryThreadPrivacy =>
      'Only the committee sees this conversation.';

  @override
  String get inquiryReopened => 'The inquiry was reopened';

  @override
  String get inquiryMarkedHandled => 'The inquiry was marked as handled';

  @override
  String get inquiryReopen => 'Reopen';

  @override
  String get inquiryMarkHandled => 'Mark as handled';

  @override
  String get inquiryReplyHintCommittee => 'Reply as the committee…';

  @override
  String get inquiryReplyHintHandled => 'Writing will reopen the inquiry…';

  @override
  String get inquiryReplyHint => 'Add a message…';

  @override
  String get inquirySend => 'Send';

  @override
  String get inquiryErrorInvalid => 'Please write a subject and a message.';

  @override
  String get inquiryErrorTryLater =>
      'A lot of inquiries were sent today. You can continue in one of the existing inquiries or try again tomorrow.';

  @override
  String get errorAccessDenied =>
      'You don\'t have permission for this action. Check that your account and permissions are up to date.';

  @override
  String get errorAlreadyApplied =>
      'You\'re already a member of this building or have a join request waiting.';

  @override
  String get errorAlreadyMemberOrApplied =>
      'You\'re already a member of this building or have a join request waiting';

  @override
  String get errorLegalNotAccepted =>
      'Please accept the terms of use before continuing.';

  @override
  String get errorRateLimited => 'Too many attempts. Please try again later.';

  @override
  String get errorTryLater =>
      'Your previous join request to this building wasn\'t approved. You can ask again in 24 hours.';

  @override
  String get errorPostClosed => 'This post is closed to replies.';

  @override
  String get errorPostIsClosed => 'This post is closed';

  @override
  String get errorLastBuildingAdmin =>
      'The last building admin needs to appoint a replacement or archive the building before leaving.';

  @override
  String get errorPhoneInvalid =>
      'Enter a valid Israeli mobile number, or leave the field empty.';

  @override
  String get errorPhoneTaken =>
      'This phone number already belongs to another account.';

  @override
  String get errorBuildingNeedsAdmin =>
      'The building needs an approved building admin before it can be restored.';

  @override
  String get errorMemberIsAdmin =>
      'To remove a building admin, first remove their admin permission.';

  @override
  String get errorRemoveAdminFirst =>
      'First remove the building admin permission.';

  @override
  String get errorInvalidArgument => 'Please check the details you entered.';

  @override
  String get errorInvalidState =>
      'This request has already changed. Try refreshing.';

  @override
  String get errorBuildingExists =>
      'A building with this address and name already exists.';

  @override
  String get errorActionFailed =>
      'We couldn\'t complete the action. Please try again.';

  @override
  String get errorNoConnection =>
      'We couldn\'t connect right now. Check your connection and try again.';

  @override
  String get errorNameLength => 'Enter a name between 2 and 100 characters';

  @override
  String get errorLeaveViaExit =>
      'To leave, use the option to leave the building.';

  @override
  String get errorReplyNotFound => 'Reply not found';

  @override
  String get errorReplyInvalid => 'This reply isn\'t valid';

  @override
  String get errorReasonTooLong => 'The explanation is too long';

  @override
  String get errorReportOwnContent => 'You can\'t report something you wrote.';

  @override
  String get errorBuildingDetailsInvalid =>
      'The building details aren\'t valid';

  @override
  String get errorHomeNameTooLong => 'The home name is too long';

  @override
  String get errorApartmentDigitsOnly =>
      'The apartment number can contain digits only';

  @override
  String get errorRequestNotFound => 'Request not found';

  @override
  String get errorPhotosInvalid => 'These photos aren\'t valid';

  @override
  String get errorPhotoNotFound => 'Photo not found';

  @override
  String get errorJoinApprovalRequired =>
      'Your join request needs to be approved first';

  @override
  String get errorContentInvalid => 'This content isn\'t valid';

  @override
  String get errorPostNotFound => 'Post not found';

  @override
  String get errorCannotEdit => 'This can\'t be edited';

  @override
  String get errorOnlyAuthorCanChangeStatus =>
      'Only the author can change the status';

  @override
  String get errorAdminPermissionRequired => 'Admin permission is required';

  @override
  String get errorBuildingCodeInvalid => 'The building code isn\'t valid';

  @override
  String get errorSignInAgain => 'Please sign in again';

  @override
  String get platformTitle => 'Platform admin';

  @override
  String get platformSubtitle =>
      'Users, buildings and requests · Changes are saved in the log';

  @override
  String get platformCrashTestTooltip =>
      'Send a test report to crash monitoring';

  @override
  String get platformCrashTestSent =>
      'Test report sent. It will appear in Sentry within a minute.';

  @override
  String get platformCrashTestFailed =>
      'The report wasn\'t sent. Check SENTRY_DSN.';

  @override
  String get platformSearch => 'Search';

  @override
  String get platformNoResults => 'No results found';

  @override
  String get platformPrevious => 'Previous';

  @override
  String get platformNext => 'Next';

  @override
  String platformPage(int page) {
    return 'Page $page';
  }

  @override
  String get platformPreviewOnly => 'This is a design preview only';

  @override
  String get platformSectionUsers => 'Users';

  @override
  String get platformSectionBuildings => 'Buildings';

  @override
  String get platformSectionApplications => 'Requests';

  @override
  String get platformSectionAudit => 'Activity log';

  @override
  String get platformActionArchive => 'Archive building';

  @override
  String get platformActionRestore => 'Restore building';

  @override
  String get platformActionApproveBuilding => 'Approve for the building';

  @override
  String get platformArchiveExplain =>
      'The building will close to activity for all residents, and its history will be kept.';

  @override
  String get platformRestoreExplain =>
      'The building will reopen for activity and for joining, with its existing permissions.';

  @override
  String get platformApproveBuildingExplain =>
      'This approval is on behalf of the building. In an apartment that has an admin, the apartment admin must approve too.';

  @override
  String get platformActionReason => 'Reason for the action';

  @override
  String get platformActionReasonRequired =>
      'Add a short reason for the action';

  @override
  String get platformSaving => 'Saving…';

  @override
  String get platformConfirmAction => 'Confirm action';

  @override
  String get platformFieldPhone => 'Phone';

  @override
  String get platformFieldActiveBuildings => 'Active buildings';

  @override
  String get platformFieldPermission => 'Permission';

  @override
  String get platformRolePlatformAdmin => 'Platform admin';

  @override
  String get platformRoleUser => 'User';

  @override
  String get platformFieldStatus => 'Status';

  @override
  String get platformStatusArchived => 'Archived';

  @override
  String get platformStatusActive => 'Active';

  @override
  String get platformStatusInactive => 'Inactive';

  @override
  String get platformFieldResidents => 'Residents';

  @override
  String get platformFieldPendingRequests => 'Pending requests';

  @override
  String get platformFieldManagement => 'Management';

  @override
  String get platformNoBuildingAdmin => 'No approved building admin';

  @override
  String platformApplicationSubtitle(String building, String apartment) {
    return '$building · Apartment $apartment';
  }

  @override
  String get platformFieldBuildingApproval => 'Building approval';

  @override
  String get platformFieldApartmentApproval => 'Apartment approval';

  @override
  String get platformApprovalReceived => 'Approved';

  @override
  String get platformApprovalPending => 'Pending';

  @override
  String get platformApartmentApprovalNotNeeded => 'New apartment — not needed';

  @override
  String get platformApprovalPendingApartmentAdmin =>
      'Waiting for the apartment admin';

  @override
  String get platformFieldBuilding => 'Building';

  @override
  String get platformFieldReason => 'Reason';

  @override
  String get platformFieldTime => 'Time';

  @override
  String get platformFieldTargetId => 'Target ID';

  @override
  String get platformAuditJoin => 'Join request';

  @override
  String get platformAuditLeave => 'Left a building';

  @override
  String get platformAuditApproveBuilding => 'Join approved for the building';

  @override
  String get platformAuditApproveApartment => 'Join approved for the apartment';

  @override
  String get platformAuditArchive => 'Building archived';

  @override
  String get platformAuditProfileUpdated => 'Profile edited';

  @override
  String get platformAuditBuildingAdminGranted => 'Building admin appointed';

  @override
  String get platformAuditBuildingAdminRevoked =>
      'Building admin permission removed';

  @override
  String get platformAuditConsoleArchive =>
      'Building archived from platform admin';

  @override
  String get platformAuditConsoleRestore =>
      'Building restored from platform admin';

  @override
  String get platformAuditConsoleApproveBuilding =>
      'Join approved from platform admin';

  @override
  String get platformAuditPlatformAdminGranted =>
      'Platform admin permission granted';

  @override
  String get platformAuditApartmentAdminSuccession =>
      'Apartment admin role passed on';

  @override
  String platformAuditOther(String action) {
    return 'Action: $action';
  }

  @override
  String get menuMyBuildings => 'My buildings';

  @override
  String get menuMyBuildingsExplain =>
      'Pick a home and see only what belongs to it.';

  @override
  String get menuCreateBuilding => 'Create a new building';

  @override
  String get menuJoinWithCode => 'Join with a building code';

  @override
  String get menuInviteTitle => 'Invite your neighbors';

  @override
  String get menuJoinCodeLabel => 'Building code for joining';

  @override
  String menuCodeSemantics(String code) {
    return 'Building code $code';
  }

  @override
  String get menuCodeCopied => 'Building code copied';

  @override
  String get menuCopyCode => 'Copy code';

  @override
  String menuInviteMessage(
    String building,
    String app,
    String link,
    String code,
  ) {
    return 'Join \"$building\" on $app:\n$link\nBuilding code: $code';
  }

  @override
  String get menuInviteCopied =>
      'Invitation copied. You can paste it and send.';

  @override
  String get menuCopyInvite => 'Copy invitation with link';

  @override
  String get menuLobbyQr => 'QR code for the lobby';

  @override
  String get menuRotateCode => 'Replace the code';

  @override
  String get menuCodeExplainLive =>
      'The code lets people send a join request; access opens after approval.';

  @override
  String get menuCodeExplainDemo =>
      'In the local preview the code works only during this run.';

  @override
  String get menuArchiveConfirmTitle => 'Archive the building?';

  @override
  String get menuLeaveConfirmTitle => 'Leave the building?';

  @override
  String menuArchiveConfirmBody(String building) {
    return 'Activity in $building will close for all residents, and new people will not be able to join. The information and history will be kept.';
  }

  @override
  String menuLeaveConfirmBody(String building) {
    return 'Your access to $building will close. To come back you will need a new join request and approval.';
  }

  @override
  String get menuArchiveBuilding => 'Archive the building';

  @override
  String get menuLeaveBuilding => 'Leave the building';

  @override
  String get menuActionFailed => 'The action could not be completed';

  @override
  String get menuGotIt => 'Got it';

  @override
  String get menuArchived => 'The building was archived';

  @override
  String get menuLeft => 'You left the building';

  @override
  String get menuRotateConfirmTitle => 'Replace the building code?';

  @override
  String get menuRotateConfirmBody =>
      'The current code and invitations sent with it will stop working. Residents who already joined are not affected.';

  @override
  String get menuCodeRotated => 'Building code replaced';

  @override
  String get menuDeleteAccountTitle => 'Delete your account?';

  @override
  String get menuDeleteAccountBody =>
      'Your name, phone number, building memberships, posts and replies will be deleted. The account cannot be restored after deletion.';

  @override
  String get menuDeleteAccount => 'Delete account';

  @override
  String get menuDeleteAccountFailed =>
      'The account cannot be deleted right now';

  @override
  String get menuHouseholdTitle => 'Your home name';

  @override
  String get menuHouseholdExplain =>
      'A shared name for the people in your home, for example The Cohen family. You can leave it empty.';

  @override
  String get menuHouseholdLabel => 'Home name';

  @override
  String get menuHouseholdSave => 'Save home name';

  @override
  String menuCreateEyebrow(String app) {
    return 'A new home on $app';
  }

  @override
  String get menuCreateTitle => 'Nice to meet you, neighbors.';

  @override
  String get menuCreateExplain =>
      'A few details and the building is ready. No need to enter all the apartments in advance.';

  @override
  String get menuBuildingNameLabel => 'Building name · optional';

  @override
  String get menuBuildingNameHint => 'If left empty, the address is shown';

  @override
  String get menuHouseholdNameLabel => 'Your home name · optional';

  @override
  String get menuHouseholdNameHint => 'For example: The Cohen family';

  @override
  String get menuFirstAdminTitle => 'You are the first admin';

  @override
  String get menuFirstAdminBody =>
      'You will be the building admin, a house committee member and the admin of your apartment. You can add more admins later.';

  @override
  String get menuCreating => 'Creating…';

  @override
  String get menuCreateSubmit => 'Create the building';

  @override
  String get homeEyebrow => 'Good to be home';

  @override
  String homeGreeting(String name) {
    return 'Hello, $name 👋';
  }

  @override
  String get homeGreetingNeighbor => 'neighbor';

  @override
  String get homeTagline =>
      'The little things that bring the building together.';

  @override
  String get homeStartTitle => 'Start with your building';

  @override
  String get homeStartExplain => 'Create a building or join with a code.';

  @override
  String get homeYourHome => 'Your home';

  @override
  String get homeDemoData => 'Demo data';

  @override
  String get homeNameHousehold => 'Name your home';

  @override
  String get homeEditHousehold => 'Edit home name';

  @override
  String get homeTodayTitle => 'What would you like to do today?';

  @override
  String get homeActionCreate => 'Create a building';

  @override
  String get homeActionCreateSub => 'Start a new home';

  @override
  String get homeActionPost => 'Post on the board';

  @override
  String get homeActionPostSub => 'An update or a request for help';

  @override
  String get homeActionJoin => 'Join a building';

  @override
  String get homeActionJoinSub => 'With the code you received';

  @override
  String get homeActionBoardSub => 'What is new with the neighbors';

  @override
  String get homeNewsTitle => 'New in the building';

  @override
  String get homeAllPosts => 'All posts';

  @override
  String get homeEmptyTitle => 'Your board starts here';

  @override
  String get homeEmptyText => 'A first update is a good way to say hello.';

  @override
  String get homePinned => 'Pinned';

  @override
  String homeOpenConversation(String replies) {
    return '$replies · open the conversation';
  }

  @override
  String get homeMeetTitle => 'Nice to meet you';

  @override
  String get homeNeighborsTitle => 'Your neighbors, closer than ever';

  @override
  String get homeNeighborsBody =>
      'Private messages to an apartment will be added later.\nOnly the participants will see their content.';

  @override
  String get myHomeNoDebt => 'Nothing owed';

  @override
  String get myHomeStatDue => 'Owed to committee';

  @override
  String get myHomeStatParking => 'Active parking';

  @override
  String get myHomeStatRequests => 'Open requests';

  @override
  String get myHomeDueTitle => 'Owed to the house committee';

  @override
  String get myHomeToCommittee => 'House committee';

  @override
  String get myHomeChargesFailed => 'We could not load the payments.';

  @override
  String get myHomeChargesNone => 'No open payments. All settled.';

  @override
  String myHomeMore(int count) {
    return 'and $count more';
  }

  @override
  String get myHomeParkingTitle => 'My parking';

  @override
  String get myHomeToParking => 'Parking';

  @override
  String get myHomeParkingFailed => 'We could not load the parking.';

  @override
  String get myHomeParkingNone =>
      'No parking space you shared or booked right now.';

  @override
  String get myHomePostsTitle => 'My posts';

  @override
  String get myHomeNewPost => 'New post';

  @override
  String get myHomePostsNone =>
      'You have not posted on the board yet. A request or an update will show up here.';

  @override
  String get myHomeChargeReported =>
      'You marked it as paid · waiting for the committee to confirm';

  @override
  String myHomeChargeLate(String date) {
    return 'Overdue · $date';
  }

  @override
  String myHomeChargeDue(String date) {
    return 'Due $date';
  }

  @override
  String get myHomeParkingSharedBooked => 'You shared · booked';

  @override
  String myHomeParkingSharedBookedBy(String name) {
    return 'You shared · booked by $name';
  }

  @override
  String get myHomeParkingSharedFree => 'You shared · still free';

  @override
  String myHomeParkingBooked(String apartment) {
    return 'You booked · from apartment $apartment';
  }

  @override
  String myHomeParkingSpace(String space) {
    return 'Parking space $space';
  }

  @override
  String myHomeParkingRange(String from, String to) {
    return '$from to $to';
  }

  @override
  String get myHomeNow => 'Now';

  @override
  String get myHomePostRequestDone => 'Request · handled';

  @override
  String get myHomePostRequestOpen => 'Request · open';

  @override
  String get myHomePostUpdate => 'Update';

  @override
  String myHomePostReplies(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count replies',
      one: '1 reply',
      zero: 'No replies yet',
    );
    return '$_temp0';
  }

  @override
  String get residentsUnavailable => 'The building is not available right now.';

  @override
  String get residentsManageTitle => 'Building info and management';

  @override
  String residentsApartment(String apartment) {
    return 'Apartment $apartment';
  }

  @override
  String get residentsRoleBuildingAdmin => 'Building admin';

  @override
  String get residentsRoleResident => 'Resident';

  @override
  String get residentsRoleApartmentAdmin => 'Apartment admin';

  @override
  String get residentsArchiveExplain =>
      'Archiving closes the building for activity and for joining, and keeps its history.';

  @override
  String get residentsDemoteExplain =>
      'You can remove the building admin permission. They stay a member of the building.';

  @override
  String get residentsPromoteExplain =>
      'A building admin can approve join requests, appoint admins and archive the building.';

  @override
  String get residentsDemote => 'Remove building admin permission';

  @override
  String get residentsPromote => 'Make building admin';

  @override
  String get residentsRemove => 'Remove from the building';

  @override
  String residentsRemoveConfirmTitle(String name) {
    return 'Remove $name from the building?';
  }

  @override
  String residentsPromoteConfirmTitle(String name) {
    return 'Make $name a building admin?';
  }

  @override
  String residentsDemoteConfirmTitle(String name) {
    return 'Remove the admin permission of $name?';
  }

  @override
  String get residentsRemoveConfirmBody =>
      'Access to the board, the residents and the parking will close, and future parking bookings will be canceled. Coming back will need a new join request.';

  @override
  String get residentsRoleConfirmBody =>
      'The change is about managing the building. The apartment admin role stays as it is.';

  @override
  String get residentsConfirmChange => 'Confirm the change';

  @override
  String get residentsTitle => 'Residents of the building';

  @override
  String get residentsSortedExplain =>
      'Sorted by apartment · the apartment admin comes first';

  @override
  String get residentsAvatarFallback => 'N';

  @override
  String residentsNameMine(String name) {
    return '$name (me)';
  }

  @override
  String get residentsEmpty => 'No residents to show right now.';

  @override
  String get glassLoading => 'Loading…';

  @override
  String get crashTestMessage =>
      'Crash reporting test from the system admin screen (safe to ignore)';

  @override
  String get authBadReturnAddress => 'The sign-in return address is not valid.';

  @override
  String get joinRequestSent =>
      'Request sent. We\'ll let you know when it\'s approved.';

  @override
  String get joinUpdatesTitle => 'Updates and requests';

  @override
  String get joinUpdatesIntro =>
      'Access to the building\'s content opens only after the required approvals.';

  @override
  String get joinUpToDateTitle => 'All caught up';

  @override
  String get joinUpToDateBody =>
      'There are no new updates or requests right now.';

  @override
  String get joinAcceptedTitle => 'You\'re in';

  @override
  String joinAcceptedBody(String building) {
    return 'Your request to join $building was approved. Welcome!';
  }

  @override
  String get joinOpenBuilding => 'Open the building';

  @override
  String get joinToInquiries => 'Go to committee messages';

  @override
  String get joinMyRequests => 'My join requests';

  @override
  String get joinDemoAdminsTag => 'Test tool · simulated admins';

  @override
  String get joinApproveBuilding => 'Approve joining the building';

  @override
  String get joinDemoApproveBuilding => 'Simulate building admin approval';

  @override
  String get joinApproveApartment => 'Approve joining the apartment';

  @override
  String get joinDemoApproveApartment => 'Simulate apartment admin approval';

  @override
  String get joinWithdraw => 'Cancel request';

  @override
  String get joinReject => 'Reject request';

  @override
  String joinApartmentLabel(String apartment) {
    return 'Apartment $apartment';
  }

  @override
  String get joinBuildingAdmin => 'Building admin';

  @override
  String get joinApartmentAdmin => 'Apartment admin';

  @override
  String get joinNewApartmentMine =>
      'New apartment: once the building approves, you\'ll be its first apartment admin.';

  @override
  String get joinNewApartmentOther =>
      'New apartment: the first person to join becomes the apartment admin.';

  @override
  String get joinApproved => 'Approved';

  @override
  String get joinWaiting => 'Waiting for approval';

  @override
  String get joinApprovedSwitch =>
      'Your join request was approved. You can switch to the new building at the top.';

  @override
  String joinRejectTitle(String name) {
    return 'Reject the request from $name?';
  }

  @override
  String get joinRejectBody =>
      'They\'ll be told the request wasn\'t approved and can send a new one.';

  @override
  String joinUpdateQuote(String text) {
    return '“$text”';
  }

  @override
  String get joinUpdateRejectedTitle => 'Request not approved';

  @override
  String joinUpdateRejectedBody(String building) {
    return 'Your request to join $building wasn\'t approved. You can check the details and send a new request.';
  }

  @override
  String get joinUpdateRemovedTitle =>
      'Your membership in the building has ended';

  @override
  String joinUpdateRemovedBody(String building) {
    return 'The building admin removed your membership in $building.';
  }

  @override
  String get joinUpdateBoardReplyTitle => 'New reply to your post';

  @override
  String get joinUpdateBoardReportTitle => 'Content on the board was reported';

  @override
  String get joinUpdateBoardReportHint =>
      'You can handle the report from the building info and management screen.';

  @override
  String get joinUpdateParkingBookedTitle => 'Your parking space was booked';

  @override
  String joinUpdateParkingBookedBody(
    String space,
    String when,
    String building,
  ) {
    return 'Parking space $space$when · $building';
  }

  @override
  String get joinUpdateParkingBookingCancelledTitle =>
      'Parking booking canceled';

  @override
  String joinUpdateParkingBookingCancelledBody(String space, String when) {
    return 'Parking space $space$when is available to neighbors again.';
  }

  @override
  String get joinUpdateParkingOfferCancelledTitle => 'Parking sharing canceled';

  @override
  String joinUpdateParkingOfferCancelledBody(String space, String when) {
    return 'Parking space $space$when is no longer reserved for you.';
  }

  @override
  String get joinUpdateInquiryTitle => 'New message to the house committee';

  @override
  String get joinUpdateInquiryReplyTitle =>
      'The house committee replied to your message';

  @override
  String get joinUpdateGenericTitle => 'New update';

  @override
  String get joinCodeRequired => 'Enter the building code';

  @override
  String get joinCodeNotFound => 'No building found with this code';

  @override
  String get joinFormEyebrow => 'Joining your neighbors';

  @override
  String get joinFormTitle => 'There\'s a place for you here.';

  @override
  String get joinFormIntro => 'Enter the code you got from the building admin.';

  @override
  String get joinCodeLabel => 'Building code';

  @override
  String get joinDemoCodeHint =>
      'Test code: NEIGHBOR. Apartments 1, 2 and 12 have an apartment admin.';

  @override
  String get joinCheckCode => 'Check the code';

  @override
  String get joinCheckingApartment => 'Checking the apartment…';

  @override
  String get joinCheckApartmentAgain => 'Check the apartment again';

  @override
  String get joinExistingHomeTitle => 'Joining an existing home';

  @override
  String get joinNewHomeTitle => 'A new home in the building';

  @override
  String get joinNeedsBothApprovals =>
      'Your request goes to the building admin and the home\'s admin. Both approvals are needed before access opens.';

  @override
  String get joinExistingHomeNote =>
      'Your request goes to the building admin. The home keeps its existing name.';

  @override
  String get joinNewHomeNote =>
      'Once the building admin approves, you\'ll be this home\'s first admins.';

  @override
  String get joinHouseholdLabel => 'Home name · optional';

  @override
  String get joinHouseholdHint => 'For example: The Cohen family';

  @override
  String get joinFloorLabel => 'Floor · optional';

  @override
  String get joinSubmit => 'Send join request';

  @override
  String get addressStreetCity => 'Street and city';

  @override
  String get addressRequired => 'Enter an address';

  @override
  String get addressTooLong => 'The address is too long';

  @override
  String get addressNumberLabel => 'House number / building identifier';

  @override
  String get addressNumberHint => 'For example: 216 or 216 entrance A';

  @override
  String get addressNumberHelper =>
      'Free text — you can also add the building entrance.';

  @override
  String get addressNumberRequired => 'Enter a house number';

  @override
  String get addressPickHint =>
      'Pick a street and city from the list, or type them in.';

  @override
  String get addressSource =>
      'Street list: Population and Immigration Authority · data.gov.il';

  @override
  String get consentAlmostHome => 'Almost home';

  @override
  String get consentTitle => 'Nice to meet you,\nnice to be neighbors.';

  @override
  String get consentIntro =>
      'Before you come in, get to know the terms of use\nand how we handle your information.';

  @override
  String consentListAnd(String list, String last) {
    return '$list and $last';
  }

  @override
  String consentAccept(String documents) {
    return 'I have read and agree to $documents.';
  }

  @override
  String get consentSaving => 'One moment, saving…';

  @override
  String get consentContinue => 'Agree and continue';

  @override
  String consentVersion(String version) {
    return 'Version $version';
  }

  @override
  String get consentCloseDocument => 'Close the document';

  @override
  String consentBackToApp(String app) {
    return 'Back to $app';
  }

  @override
  String get consentTermsTitle => 'Terms of use';

  @override
  String get consentPrivacyTitle => 'Privacy policy';

  @override
  String get consentPrivacySubtitle => 'How we handle your information';

  @override
  String consentTermsSubtitle(String app) {
    return 'The rules for using $app';
  }

  @override
  String get startupLoading => 'Loading the building…';

  @override
  String get startupErrorTitle => 'Something went wrong';

  @override
  String get startupTagline => 'One home.\nLots of good neighbors.';

  @override
  String get startupIntro =>
      'Everything happening in the building, in one simple place.\nStay up to date, help out and run the building together.';

  @override
  String get startupSigningIn => 'Signing in…';

  @override
  String get startupSignInGoogle => 'Sign in with Google';

  @override
  String startupJoinOrCreate(String app) {
    return 'Join with a building code, or create a new home on $app.';
  }

  @override
  String get accountSignOut => 'Sign out';

  @override
  String get accountMenuTooltip => 'My account';

  @override
  String get accountProfile => 'My profile';

  @override
  String get accountAppearanceItem => 'Appearance: light or dark';

  @override
  String get accountPlatform => 'System management';

  @override
  String get accountProfileIntro => 'This is how your neighbors will know you.';

  @override
  String get accountNameLabel => 'Full name';

  @override
  String get accountNameTooShort => 'Enter a name with at least two characters';

  @override
  String get accountPhoneLabel => 'Mobile phone (optional)';

  @override
  String get accountPhoneInvalid => 'Enter a valid Israeli mobile number';

  @override
  String get accountSaving => 'Saving…';

  @override
  String get accountSaveProfile => 'Save profile';

  @override
  String get accountDelete => 'Delete account';

  @override
  String get accountDeleteNote =>
      'Deletes your details, your building memberships and the content you wrote.';

  @override
  String get accountAppearanceTitle => 'Appearance';

  @override
  String get accountAppearanceSaved => 'Your choice is saved on this device.';

  @override
  String get accountAppearanceSystem => 'Same as phone';

  @override
  String get accountAppearanceLight => 'Light';

  @override
  String get accountAppearanceDark => 'Dark';

  @override
  String get parkingDayLetterSunday => 'Su';

  @override
  String get parkingDayLetterMonday => 'Mo';

  @override
  String get parkingDayLetterTuesday => 'Tu';

  @override
  String get parkingDayLetterWednesday => 'We';

  @override
  String get parkingDayLetterThursday => 'Th';

  @override
  String get parkingDayLetterFriday => 'Fr';

  @override
  String get parkingDayLetterSaturday => 'Sa';

  @override
  String get parkingDayNameSunday => 'Sunday';

  @override
  String get parkingDayNameMonday => 'Monday';

  @override
  String get parkingDayNameTuesday => 'Tuesday';

  @override
  String get parkingDayNameWednesday => 'Wednesday';

  @override
  String get parkingDayNameThursday => 'Thursday';

  @override
  String get parkingDayNameFriday => 'Friday';

  @override
  String get parkingDayNameSaturday => 'Saturday';

  @override
  String parkingDayMonth(int day, int month) {
    return '$month/$day';
  }

  @override
  String parkingDayAndTime(String day, String date, String time) {
    return '$day $date at $time';
  }

  @override
  String parkingDaySemantics(String name) {
    return '$name';
  }

  @override
  String get parkingEveryDay => 'Every day';

  @override
  String get parkingWorkweek => 'Sun–Thu';

  @override
  String get parkingErrorLabelTaken =>
      'This parking space is already registered in the building. Check that the number is correct.';

  @override
  String get parkingErrorOverlap =>
      'This parking space is already shared for the hours you chose.';

  @override
  String get parkingErrorInvalidRange =>
      'Choose a valid future time range of up to 90 days.';

  @override
  String get parkingErrorUnavailable =>
      'This parking space is no longer available. The list will refresh and you can pick another one.';

  @override
  String get parkingErrorExpired => 'This parking time has already ended.';

  @override
  String get parkingErrorOwnSpace =>
      'This parking space belongs to your apartment, so there\'s no need to book it.';

  @override
  String get parkingErrorHasBooking =>
      'This parking space has an upcoming booking. Cancel the booked share first, then you can remove it.';

  @override
  String get parkingErrorCheckSpaceDetails => 'Check the parking space details';

  @override
  String get parkingErrorCheckInput => 'Check the details you entered.';

  @override
  String get parkingErrorPickDay => 'Choose at least one day.';

  @override
  String get parkingErrorNoFutureWindow =>
      'There is no upcoming time in the range you chose.';

  @override
  String parkingRemoveTitle(String label) {
    return 'Remove parking space $label?';
  }

  @override
  String get parkingRemoveBody =>
      'Free times you shared for this parking space will be canceled. The history is kept, and you can add the space again later.';

  @override
  String get parkingRemoveConfirm => 'Remove parking space';

  @override
  String get parkingRemoved => 'Parking space removed';

  @override
  String get parkingActionFailed => 'Something went wrong';

  @override
  String get parkingActionIncomplete => 'The action wasn\'t completed';

  @override
  String get parkingDetailsUpdated => 'Parking space details updated';

  @override
  String get parkingPublished =>
      'Your parking space is shared with the neighbors';

  @override
  String get parkingCancelShareTitle => 'Stop sharing this parking space?';

  @override
  String get parkingCancelBookingTitle => 'Cancel the booking?';

  @override
  String parkingBookTitle(String label) {
    return 'Book parking space $label?';
  }

  @override
  String parkingRangeTwoLines(String from, String to) {
    return 'From $from\nuntil $to';
  }

  @override
  String parkingRangeOneLine(String from, String to) {
    return 'From $from until $to';
  }

  @override
  String get parkingCancelShareBody =>
      'The share will be closed. If the parking space is already booked, the booking is canceled too and the neighbor who booked it will see that.';

  @override
  String get parkingCancelBookingBody =>
      'The parking space will be available to neighbors again for the whole time range.';

  @override
  String get parkingBookBody =>
      'Sharing is free. The whole time range is reserved for you right away, with no further approval.';

  @override
  String get parkingCancelConfirm => 'Confirm cancellation';

  @override
  String get parkingBookConfirm => 'Book for free';

  @override
  String get parkingCancelSaved => 'Cancellation saved';

  @override
  String get parkingBooked => 'The parking space is booked for you';

  @override
  String get parkingEyebrow => 'Making room for neighbors';

  @override
  String get parkingTitle => 'Our parking';

  @override
  String get parkingIntro =>
      'Parking space free at your place? It could make a neighbor\'s day.';

  @override
  String get parkingShareMine => 'Share my parking space';

  @override
  String get parkingSectionAvailable => 'Available';

  @override
  String get parkingSectionOurs => 'Our spaces';

  @override
  String get parkingSectionMyBookings => 'My bookings';

  @override
  String get parkingSectionHistory => 'History';

  @override
  String parkingOfApartment(String apartment) {
    return 'Belongs to apartment $apartment';
  }

  @override
  String parkingApartment(String apartment) {
    return 'Apartment $apartment';
  }

  @override
  String get parkingOurSpace => 'Our parking space';

  @override
  String get parkingShareFreeTime => 'Share a free time';

  @override
  String get parkingEditDetails => 'Edit details';

  @override
  String get parkingRemove => 'Remove';

  @override
  String get parkingSharedTimesTitle => 'Times we shared';

  @override
  String get parkingEmptyAvailableTitle => 'No parking spaces available yet';

  @override
  String get parkingEmptyAvailableBody =>
      'When a neighbor shares a parking space, you can book it here.';

  @override
  String get parkingEmptyOursTitle =>
      'Your home\'s parking spaces, in one place';

  @override
  String get parkingEmptyOursBody =>
      'Tap \"Share my parking space\", choose when it\'s free, and that\'s it. The space is saved for everyone in your home.';

  @override
  String get parkingEmptyBookingsTitle => 'You have no bookings yet';

  @override
  String get parkingEmptyBookingsBody =>
      'A parking space you book will show up here with its times and location.';

  @override
  String get parkingEmptyHistoryTitle => 'No history yet';

  @override
  String get parkingEmptyHistoryBody =>
      'Shares and bookings that ended or were canceled will show up here.';

  @override
  String get parkingStatusBooked => 'Booked';

  @override
  String parkingStatusBookedBy(String name) {
    return 'Booked · $name';
  }

  @override
  String get parkingStatusBookingCancelled => 'Booking canceled';

  @override
  String parkingStatusBookingCancelledBy(String name) {
    return 'Booking canceled · $name';
  }

  @override
  String get parkingStatusShareCancelled => 'Share canceled';

  @override
  String get parkingStatusNotBooked => 'Not booked';

  @override
  String get parkingStatusBookedForYou => 'Booked for you';

  @override
  String get parkingStatusCancelledAvailable =>
      'Booking canceled · Space available';

  @override
  String get parkingStatusFreeShare => 'Shared for free';

  @override
  String parkingSpaceName(String label) {
    return 'Parking space $label';
  }

  @override
  String parkingSubtitleWithLevel(String subtitle, String level) {
    return '$subtitle · Level $level';
  }

  @override
  String get parkingBookWholeRange => 'Book the whole time range';

  @override
  String get parkingCancelShare => 'Stop sharing';

  @override
  String get parkingCancelBooking => 'Cancel booking';

  @override
  String parkingDetailsTitle(String label) {
    return 'Parking space $label details';
  }

  @override
  String parkingDetailsIntro(String apartment) {
    return 'This parking space belongs to apartment $apartment. Everyone in your home can share it.';
  }

  @override
  String get parkingShareIntro =>
      'Three short steps, and a neighbor can book it with one tap.';

  @override
  String get parkingLabelOrMarkingField => 'Parking space number or marking';

  @override
  String get parkingLabelHint => 'For example 42 or A-12';

  @override
  String get parkingLabelOrMarkingRequired => 'Enter the parking space marking';

  @override
  String get parkingLevelOptionalField => 'Level (optional)';

  @override
  String get parkingLevelHint => 'For example -1';

  @override
  String get parkingFindItOptionalField => 'How do you find it? (optional)';

  @override
  String get parkingFindItHint => 'For example next to the elevator';

  @override
  String get parkingStepWhich => 'Which parking space?';

  @override
  String get parkingOtherSpace => 'Another parking space';

  @override
  String get parkingNumberField => 'Parking space number';

  @override
  String get parkingNumberRequired => 'Enter the parking space number';

  @override
  String parkingSavedForApartment(String apartment) {
    return 'We\'ll save it for apartment $apartment, so next time you only choose when.';
  }

  @override
  String get parkingStepWhen => 'When is it free?';

  @override
  String get parkingModeContinuous => 'One stretch';

  @override
  String get parkingModeContinuousTooltip =>
      'For example: away on a trip, free from Thursday until Tuesday';

  @override
  String get parkingModeRegular => 'Regular days';

  @override
  String get parkingModeRegularTooltip =>
      'For example: at work Sun–Thu 7:00–14:00';

  @override
  String parkingFromMoment(String when) {
    return 'From $when';
  }

  @override
  String parkingUntil(String when) {
    return 'Until $when';
  }

  @override
  String parkingFromClock(String time) {
    return 'From $time';
  }

  @override
  String get parkingWhichDays => 'Which days?';

  @override
  String get parkingWhichHours => 'Which hours?';

  @override
  String get parkingHowLong => 'For how long?';

  @override
  String get parkingWeeksOne => 'This week';

  @override
  String get parkingWeeksTwo => 'Two weeks';

  @override
  String get parkingWeeksFour => 'A month';

  @override
  String get parkingStepWhere => 'Where is it? (optional)';

  @override
  String get parkingLevelField => 'Level';

  @override
  String get parkingNotesField => 'Notes for neighbors';

  @override
  String get parkingNotesHint => 'For example: row C, next to the elevator';

  @override
  String parkingSummaryContinuous(String from, String to) {
    return 'Available from $from until $to.';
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
      other: '$count times',
      one: 'one time',
    );
    return 'Available $days, between $from and $to, $period ($_temp0).';
  }

  @override
  String get parkingSummaryEveryDay => 'every day';

  @override
  String parkingSummaryDays(String days) {
    return 'on $days';
  }

  @override
  String get parkingSummaryPeriodOne => 'this week';

  @override
  String get parkingSummaryPeriodTwo => 'for two weeks';

  @override
  String get parkingSummaryPeriodFour => 'for a month';

  @override
  String get parkingSummaryTheSpace => 'The parking space';

  @override
  String parkingSummaryLine(String space, String summary) {
    return '$space: $summary\nIt\'s free, and any neighbor can book it with one tap.';
  }

  @override
  String get parkingSaveDetails => 'Save details';

  @override
  String get parkingPublish => 'Share with neighbors';
}
