import '../repositories/auth_repository.dart';
import '../entities/user_entity.dart';

class SignInWithGoogleUseCase {
  final AuthRepository _repository;

  SignInWithGoogleUseCase(this._repository);

  Future<UserEntity> execute() => _repository.signInWithGoogle();
}

class SignInWithPhoneUseCase {
  final AuthRepository _repository;

  SignInWithPhoneUseCase(this._repository);

  Future<void> execute({
    required String phoneNumber,
    required Function(String verificationId, int? resendToken) codeSent,
    required Function(String error) verificationFailed,
    required Function(String verificationId) codeAutoRetrievalTimeout,
    int? forceResendingToken,
  }) {
    return _repository.signInWithPhone(
      phoneNumber: phoneNumber,
      codeSent: codeSent,
      verificationFailed: verificationFailed,
      codeAutoRetrievalTimeout: codeAutoRetrievalTimeout,
      forceResendingToken: forceResendingToken,
    );
  }
}

class VerifyOtpUseCase {
  final AuthRepository _repository;

  VerifyOtpUseCase(this._repository);

  Future<UserEntity> execute({
    required String verificationId,
    required String smsCode,
  }) {
    return _repository.verifyOtp(
      verificationId: verificationId,
      smsCode: smsCode,
    );
  }
}

class SignOutUseCase {
  final AuthRepository _repository;

  SignOutUseCase(this._repository);

  Future<void> execute() => _repository.signOut();
}

class SignInWithEmailUseCase {
  final AuthRepository _repository;

  SignInWithEmailUseCase(this._repository);

  Future<UserEntity> execute({
    required String email,
    required String password,
  }) {
    return _repository.signInWithEmail(email: email, password: password);
  }
}

class SignUpWithEmailUseCase {
  final AuthRepository _repository;

  SignUpWithEmailUseCase(this._repository);

  Future<UserEntity> execute({
    required String email,
    required String password,
    required String name,
  }) {
    return _repository.signUpWithEmail(
      email: email,
      password: password,
      name: name,
    );
  }
}

class SendPasswordResetEmailUseCase {
  final AuthRepository _repository;

  SendPasswordResetEmailUseCase(this._repository);

  Future<void> execute(String email) =>
      _repository.sendPasswordResetEmail(email);
}

class SendEmailVerificationUseCase {
  final AuthRepository _repository;

  SendEmailVerificationUseCase(this._repository);

  Future<void> execute() => _repository.sendEmailVerification();
}

class CheckEmailVerifiedUseCase {
  final AuthRepository _repository;

  CheckEmailVerifiedUseCase(this._repository);

  Future<bool> execute() => _repository.checkEmailVerified();
}
