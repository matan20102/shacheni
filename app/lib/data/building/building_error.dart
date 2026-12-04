import 'package:supabase_flutter/supabase_flutter.dart';

import '../../l10n/l10n.dart';

String buildingErrorMessage(Object error) {
  if (error is StateError) return error.message.toString();
  if (error is PostgrestException) {
    return switch (error.message) {
      'ACCESS_DENIED' => tr.errorAccessDenied,
      'ALREADY_APPLIED' => tr.errorAlreadyApplied,
      'LEGAL_NOT_ACCEPTED' => tr.errorLegalNotAccepted,
      'RATE_LIMITED' => tr.errorRateLimited,
      'TRY_LATER' => tr.errorTryLater,
      'POST_CLOSED' => tr.errorPostClosed,
      'LAST_BUILDING_ADMIN' => tr.errorLastBuildingAdmin,
      'PHONE_INVALID' => tr.errorPhoneInvalid,
      'PHONE_TAKEN' => tr.errorPhoneTaken,
      'BUILDING_NEEDS_ADMIN' => tr.errorBuildingNeedsAdmin,
      'MEMBER_IS_ADMIN' => tr.errorMemberIsAdmin,
      'INVALID_ARGUMENT' => tr.errorInvalidArgument,
      'INVALID_STATE' => tr.errorInvalidState,
      _ =>
        error.code == '23505' ? tr.errorBuildingExists : tr.errorActionFailed,
    };
  }
  return tr.errorNoConnection;
}
