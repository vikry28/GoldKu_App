import '../../data/models/user_model.dart';

abstract class AccountRepository {
  Future<UserModel?> getUserProfile(String uid);
  Future<void> updateUserProfile(UserModel user);
  Future<void> deleteAccount(String uid);
  Future<String> uploadProfilePhoto(String uid, String filePath);
  Future<void> deleteProfilePhoto(String uid);
}
