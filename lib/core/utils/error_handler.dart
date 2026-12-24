import 'package:firebase_core/firebase_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../localization/l10n/app_localizations.dart';
import 'logger.dart';
import 'exceptions.dart';
import 'dart:io';

class UIErrorHandler {
  UIErrorHandler._();

  static String map(dynamic error, {BuildContext? context, String? fallback}) {
    // Log the full technical error for debugging
    AppLogger.error('$error');

    final l10n = context != null ? AppLocalizations.of(context) : null;
    final defaultFallback =
        fallback ?? (l10n?.errorTitle ?? 'An unexpected error occurred');

    if (error is FirebaseException) {
      return _handleFirebaseError(error, l10n);
    } else if (error is TransactionLimitException) {
      return l10n?.errorDailyLimitReached ?? error.message;
    } else if (error is SocketException) {
      return l10n?.authNetworkRequestFailed ??
          'Network error. Please check your connection.';
    } else if (error is Exception) {
      final msg = error.toString().toLowerCase();
      if (msg.contains('insufficient')) {
        return l10n?.insufficientBalance ??
            'Insufficient balance to complete action.';
      }
      if (msg.contains('not found')) {
        return 'The requested data was not found.';
      }
    }

    return defaultFallback;
  }

  static String _handleFirebaseError(
    FirebaseException e,
    AppLocalizations? l10n,
  ) {
    switch (e.code) {
      case 'permission-denied':
        return 'You do not have permission to perform this action.';
      case 'unavailable':
        return l10n?.authNetworkRequestFailed ??
            'Service is temporarily unavailable. Please try again later.';
      case 'failed-precondition':
        if (e.message?.contains('index') ?? false) {
          return 'System configuration error (Missing Index). Please contact support.';
        }
        return 'The request could not be completed due to system constraints.';
      case 'not-found':
        return 'The requested data was not found.';
      case 'already-exists':
        return 'This item already exists.';
      case 'deadline-exceeded':
        return 'Request timed out. Please check your connection.';
      default:
        return 'A database error occurred (${e.code}). Please try again.';
    }
  }
}
