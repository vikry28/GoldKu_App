import 'package:material_ui/material_ui.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/utils/logger.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/auth_usecases.dart';
import '../../data/repositories/firebase_auth_repository.dart';
import '../../../account/domain/entities/notification_entity.dart';
import '../../../account/presentation/viewmodels/account_di.dart';
import '../../../account/presentation/viewmodels/account_view_model.dart';
import '../../../../core/localization/l10n/app_localizations.dart';
import '../../../../core/providers/firebase_providers.dart';

part 'auth_viewmodel.g.dart';

@Riverpod(keepAlive: true)
class AuthViewModel extends _$AuthViewModel {
  AuthRepository get _repository => ref.read(authRepositoryProvider);

  SignInWithGoogleUseCase get _signInWithGoogleUseCase =>
      SignInWithGoogleUseCase(_repository);
  SignInWithPhoneUseCase get _signInWithPhoneUseCase =>
      SignInWithPhoneUseCase(_repository);
  VerifyOtpUseCase get _verifyOtpUseCase => VerifyOtpUseCase(_repository);
  SignOutUseCase get _signOutUseCase => SignOutUseCase(_repository);
  SignInWithEmailUseCase get _signInWithEmailUseCase =>
      SignInWithEmailUseCase(_repository);
  SignUpWithEmailUseCase get _signUpWithEmailUseCase =>
      SignUpWithEmailUseCase(_repository);
  SendPasswordResetEmailUseCase get _sendPasswordResetEmailUseCase =>
      SendPasswordResetEmailUseCase(_repository);
  SendEmailVerificationUseCase get _sendEmailVerificationUseCase =>
      SendEmailVerificationUseCase(_repository);
  CheckEmailVerifiedUseCase get _checkEmailVerifiedUseCase =>
      CheckEmailVerifiedUseCase(_repository);

  @override
  Stream<UserEntity?> build() {
    final repository = ref.watch(authRepositoryProvider);

    return repository.authStateChanges.asyncMap((user) async {
      if (user == null) return null;

      // Update FCM Token on login/refresh
      try {
        final messaging = ref.read(firebaseMessagingProvider);
        final token = await messaging.getToken();
        if (token != null) {
          await repository.updateFcmToken(token);
        }
      } catch (e) {
        AppLogger.error("Failed to update FCM token on login", e);
      }

      final fullProfile = await repository.getUserProfile(user.id);
      return fullProfile ?? user;
    });
  }

  Future<void> sendEmailVerification() async {
    final currentUser = state.value;
    state = const AsyncValue.loading();
    try {
      await _sendEmailVerificationUseCase.execute();
      state = AsyncValue.data(currentUser);
    } catch (e) {
      state = AsyncValue.data(currentUser);

      rethrow;
    }
  }

  Future<bool> checkEmailVerified() async {
    final currentUser = state.value;
    final isVerified = await _checkEmailVerifiedUseCase.execute();

    if (isVerified && currentUser != null) {
      // Reload user profile to get the latest status
      final updatedUser = await _repository.getUserProfile(currentUser.id);
      if (updatedUser != null) {
        state = AsyncValue.data(updatedUser);
      }
    }
    return isVerified;
  }

  Future<void> signInWithGoogle() async {
    state = const AsyncValue.loading();
    try {
      final user = await _signInWithGoogleUseCase.execute();

      final repository = ref.read(authRepositoryProvider);
      await repository.saveUserData(user, name: user.name);

      state = AsyncValue.data(user);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> signInWithPhone(
    String phoneNumber,
    Function(String verificationId, int? resendToken) onCodeSent, {
    int? forceResendingToken,
  }) async {
    state = const AsyncValue.loading();
    try {
      await _signInWithPhoneUseCase.execute(
        phoneNumber: phoneNumber,
        codeSent: (verificationId, resendToken) {
          AppLogger.info("Code sent: $verificationId");
          onCodeSent(verificationId, resendToken);
        },
        verificationFailed: (error) {
          String errorMessage = error.toString();
          AppLogger.error("Phone sign in failed: $errorMessage");
          state = AsyncValue.error(errorMessage, StackTrace.current);
        },
        codeAutoRetrievalTimeout: (verificationId) {
          AppLogger.info("Auto retrieval timeout: $verificationId");
        },
        forceResendingToken: forceResendingToken,
      );
    } catch (e, stack) {
      AppLogger.error("Exception in signInWithPhone", e, stack);
      state = AsyncValue.error(e.toString(), stack);
    }
  }

  Future<void> verifyOtp(
    String verificationId,
    String smsCode, {
    String? name,
    String? outlet,
  }) async {
    state = const AsyncValue.loading();
    try {
      final user = await _verifyOtpUseCase.execute(
        verificationId: verificationId,
        smsCode: smsCode,
      );

      final repository = ref.read(authRepositoryProvider);

      if (name == null) {
        // Login Flow: Check if user exists
        final exists = await repository.checkUserExists(user.id);
        if (!exists) {
          await repository.signOut();
          throw Exception(
            'Nomor ini belum terdaftar. Silakan registrasi terlebih dahulu.',
          );
        }
        // Update valid user
        await repository.saveUserData(user);
      } else {
        // Register Flow: Create user
        await repository.saveUserData(user, name: name, outlet: outlet);
      }

      state = AsyncValue.data(user);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> signOut() async {
    state = const AsyncValue.loading();
    try {
      await _signOutUseCase.execute();
      state = const AsyncValue.data(null);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> signInWithEmail(String email, String password) async {
    state = const AsyncValue.loading();
    try {
      final user = await _signInWithEmailUseCase.execute(
        email: email,
        password: password,
      );
      state = AsyncValue.data(user);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> signUpWithEmail(
    String email,
    String password,
    String name,
    String outlet,
  ) async {
    state = const AsyncValue.loading();
    try {
      final user = await _signUpWithEmailUseCase.execute(
        email: email,
        password: password,
        name: name,
      );

      // Save additional data including outlet
      final repository = ref.read(authRepositoryProvider);
      await repository.saveUserData(user, name: name, outlet: outlet);

      state = AsyncValue.data(user);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> sendPasswordResetEmail(String email) async {
    state = const AsyncValue.loading();
    try {
      await _sendPasswordResetEmailUseCase.execute(email);
      state = const AsyncValue.data(null);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
      rethrow;
    }
  }

  Future<bool> verifyFace(String imagePath) async {
    final currentUser = state.value;
    state = const AsyncValue.loading();
    try {
      final success = await _repository.verifyFace(imagePath);
      if (success && currentUser != null) {
        final updatedUser = await _repository.getUserProfile(currentUser.id);
        state = AsyncValue.data(updatedUser ?? currentUser);

        // Add Notification
        final localeCode = ref
            .read(accountViewModelProvider)
            .locale
            .languageCode;
        final appL10n = await AppLocalizations.delegate.load(
          Locale(localeCode),
        );

        await ref
            .read(addNotificationUseCaseProvider)
            .execute(
              currentUser.id,
              title: appL10n.notifFaceVerifiedTitle,
              body: appL10n.notifFaceVerifiedBody,
              type: NotificationType.security,
            );
      } else {
        state = AsyncValue.data(currentUser);
      }
      return success;
    } catch (e, stack) {
      state = AsyncValue.data(currentUser);
      AppLogger.error("Face verification failed", e, stack);
      return false;
    }
  }
}
