import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/auth_usecases.dart';
import '../../data/repositories/firebase_auth_repository.dart';

part 'auth_viewmodel.g.dart';

@Riverpod(keepAlive: true)
class AuthViewModel extends _$AuthViewModel {
  late final SignInWithGoogleUseCase _signInWithGoogleUseCase;
  late final SignInWithPhoneUseCase _signInWithPhoneUseCase;
  late final VerifyOtpUseCase _verifyOtpUseCase;
  late final SignOutUseCase _signOutUseCase;
  late final SignInWithEmailUseCase _signInWithEmailUseCase;
  late final SignUpWithEmailUseCase _signUpWithEmailUseCase;
  late final SendPasswordResetEmailUseCase _sendPasswordResetEmailUseCase;

  @override
  Stream<UserEntity?> build() {
    final repository = ref.watch(authRepositoryProvider);
    _signInWithGoogleUseCase = SignInWithGoogleUseCase(repository);
    _signInWithPhoneUseCase = SignInWithPhoneUseCase(repository);
    _verifyOtpUseCase = VerifyOtpUseCase(repository);
    _signOutUseCase = SignOutUseCase(repository);
    _signInWithEmailUseCase = SignInWithEmailUseCase(repository);
    _signUpWithEmailUseCase = SignUpWithEmailUseCase(repository);
    _sendPasswordResetEmailUseCase = SendPasswordResetEmailUseCase(repository);

    return repository.authStateChanges.asyncMap((user) async {
      if (user == null) return null;
      // Fetch full profile from Firestore to get 'name' correctly
      final fullProfile = await repository.getUserProfile(user.id);
      return fullProfile ?? user;
    });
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
    Function(String verificationId) onCodeSent,
  ) async {
    state = const AsyncValue.loading();
    try {
      await _signInWithPhoneUseCase.execute(
        phoneNumber: phoneNumber,
        codeSent: (verificationId, _) {
          onCodeSent(verificationId);
        },
        verificationFailed: (error) {
          String errorMessage = error.toString();
          if (errorMessage.contains('BILLING_NOT_ENABLED')) {
            errorMessage =
                'SMS failed: Billing not enabled. Please upgrade to Blaze plan or use a Test Phone Number in Firebase Console.';
          }
          state = AsyncValue.error(errorMessage, StackTrace.current);
        },
        codeAutoRetrievalTimeout: (verificationId) {},
      );
    } catch (e, stack) {
      state = AsyncValue.error(e.toString(), stack);
    }
  }

  Future<void> verifyOtp(
    String verificationId,
    String smsCode, {
    String? name,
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
        await repository.saveUserData(user, name: name);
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
  ) async {
    state = const AsyncValue.loading();
    try {
      final user = await _signUpWithEmailUseCase.execute(
        email: email,
        password: password,
        name: name,
      );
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
    }
  }
}
