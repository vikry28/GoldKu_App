import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import 'package:goldku_app/core/localization/l10n/app_localizations.dart';

import '../../../../core/utils/logger.dart';

class AuthErrorMapper {
  static String getMessage(Object error, BuildContext context) {
    // Log for debugging
    AppLogger.error('Auth Error: $error');

    final l10n = AppLocalizations.of(context);
    if (error is FirebaseAuthException) {
      if (l10n == null) return error.message ?? 'Auth Error';
      switch (error.code) {
        case 'invalid-email':
          return l10n.authInvalidEmail;
        case 'user-disabled':
          return l10n.authUserDisabled;
        case 'user-not-found':
          return l10n.authUserNotFound;
        case 'wrong-password':
          return l10n.authWrongPassword;
        case 'email-already-in-use':
          return l10n.authEmailAlreadyInUse;
        case 'weak-password':
          return l10n.authWeakPassword;
        case 'operation-not-allowed':
          return l10n.authOperationNotAllowed;
        case 'too-many-requests':
          return l10n.authTooManyRequests;
        case 'network-request-failed':
          return l10n.authNetworkRequestFailed;
        case 'invalid-verification-code':
          return l10n.authInvalidVerificationCode;
        case 'invalid-verification-id':
          return l10n.authInvalidVerificationId;
        case 'credential-already-in-use':
          return l10n.authCredentialAlreadyInUse;
        default:
          return l10n.authUnknownError(error.code);
      }
    }
    return l10n?.errorTitle ?? 'Authentication failed. Please try again.';
  }
}
