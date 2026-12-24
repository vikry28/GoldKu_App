import '../../data/models/user_model.dart';
import '../repositories/account_repository.dart';

class GetUserProfileUseCase {
  final AccountRepository repository;
  GetUserProfileUseCase(this.repository);

  Future<UserModel?> execute(String uid) => repository.getUserProfile(uid);
}

class UpdateUserProfileUseCase {
  final AccountRepository repository;
  UpdateUserProfileUseCase(this.repository);

  Future<void> execute(UserModel user) => repository.updateUserProfile(user);
}

class DeleteAccountUseCase {
  final AccountRepository repository;
  DeleteAccountUseCase(this.repository);

  Future<void> execute(String uid) => repository.deleteAccount(uid);
}

class UploadProfilePhotoUseCase {
  final AccountRepository repository;
  UploadProfilePhotoUseCase(this.repository);

  Future<String> execute(String uid, String filePath) =>
      repository.uploadProfilePhoto(uid, filePath);
}

class DeleteProfilePhotoUseCase {
  final AccountRepository repository;
  DeleteProfilePhotoUseCase(this.repository);

  Future<void> execute(String uid) => repository.deleteProfilePhoto(uid);
}
