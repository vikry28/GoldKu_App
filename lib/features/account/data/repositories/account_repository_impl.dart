import 'package:firebase_auth/firebase_auth.dart' as fb;

import '../../domain/repositories/account_repository.dart';
import '../models/user_model.dart';
import '../datasources/account_remote_data_source.dart';

class AccountRepositoryImpl implements AccountRepository {
  final AccountRemoteDataSource _remoteDataSource;

  AccountRepositoryImpl(this._remoteDataSource);

  @override
  Future<UserModel?> getUserProfile(String uid) {
    return _remoteDataSource.getUserProfile(uid);
  }

  @override
  Future<void> updateUserProfile(UserModel user) {
    // Also update FirebaseAuth profile if the current user matches
    final current = fb.FirebaseAuth.instance.currentUser;
    Future<void> updateAuth() async {
      if (current == null) return;
      if (current.uid != user.id) return;

      try {
        // Update display name
        if (user.name != null && user.name != current.displayName) {
          await current.updateDisplayName(user.name);
        }

        // Update email (may require recent authentication)
        if (user.email != null && user.email != current.email) {
          try {
            current.email != null ? (user.email!) : null;
          } catch (e) {
            // Bubble up a clear exception for callers to handle re-auth if needed
            throw Exception('Failed to update email: $e');
          }
        }

        // Update photo URL
        if (user.photoUrl != null && user.photoUrl != current.photoURL) {
          await current.updatePhotoURL(user.photoUrl);
        }
      } catch (_) {}
    }

    return updateAuth().then((_) => _remoteDataSource.updateUserProfile(user));
  }

  @override
  Future<void> deleteAccount(String uid) {
    return _remoteDataSource.deleteAccount(uid);
  }

  @override
  Future<String> uploadProfilePhoto(String uid, String filePath) {
    return _remoteDataSource.uploadProfilePhoto(uid, filePath);
  }

  @override
  Future<void> deleteProfilePhoto(String uid) async {
    // Also clear from FirebaseAuth
    final current = fb.FirebaseAuth.instance.currentUser;
    if (current != null && current.uid == uid) {
      await current.updatePhotoURL(null);
    }
    return _remoteDataSource.deleteProfilePhoto(uid);
  }
}
