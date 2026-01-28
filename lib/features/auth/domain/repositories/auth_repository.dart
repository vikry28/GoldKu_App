import '../entities/user_entity.dart';

abstract class AuthRepository {
  Stream<UserEntity?> get authStateChanges;
  UserEntity? get currentUser;

  Future<UserEntity> signInWithGoogle();
  Future<UserEntity> signInWithEmail({
    required String email,
    required String password,
  });
  Future<UserEntity> signUpWithEmail({
    required String email,
    required String password,
    required String name,
  });
  Future<void> signInWithPhone({
    required String phoneNumber,
    required Function(String verificationId, int? resendToken) codeSent,
    required Function(String error) verificationFailed,
    required Function(String verificationId) codeAutoRetrievalTimeout,
    int? forceResendingToken,
  });
  Future<UserEntity> verifyOtp({
    required String verificationId,
    required String smsCode,
  });
  Future<void> signOut();
  Future<void> saveUserData(UserEntity user, {String? name, String? outlet});
  Future<bool> checkUserExists(String uid);
  Future<UserEntity?> getUserProfile(String uid);
  Future<bool> verifyFace(String imagePath);
  Future<void> sendPasswordResetEmail(String email);
  Future<void> updatePassword(String newPassword);
  Future<void> deleteAccount();
  Future<void> sendEmailVerification();
  Future<bool> checkEmailVerified();
  Future<void> updateFcmToken(String token);
}
