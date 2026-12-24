import 'dart:io';
import 'package:goldku_app/core/utils/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/models/user_model.dart';
import 'account_di.dart';
import 'account_view_model.dart';

part 'edit_profile_view_model.g.dart';

@riverpod
class EditProfileViewModel extends _$EditProfileViewModel {
  @override
  AsyncValue<void> build() {
    return const AsyncValue.data(null);
  }

  Future<void> updateProfile(UserModel user) async {
    state = const AsyncValue.loading();
    try {
      await ref.read(accountRepositoryProvider).updateUserProfile(user);
      ref.read(accountViewModelProvider.notifier).syncUser(user);

      state = const AsyncValue.data(null);
    } catch (e, st) {
      state = AsyncValue.error(e.toString(), st);
    }
  }

  Future<void> updateProfilePhoto(String sourcePath) async {
    final currentUser = ref.read(accountViewModelProvider).user;
    if (currentUser == null) return;

    state = const AsyncValue.loading();
    try {
      final downloadUrl = await ref
          .read(accountRepositoryProvider)
          .uploadProfilePhoto(currentUser.id, sourcePath);

      final updatedUser = currentUser.copyWith(photoUrl: downloadUrl);
      await updateProfile(updatedUser);
    } catch (e) {
      final updatedUser = currentUser.copyWith(photoUrl: sourcePath);
      await updateProfile(updatedUser);
    }
  }

  Future<void> removeProfilePhoto() async {
    final currentUser = ref.read(accountViewModelProvider).user;
    if (currentUser == null) return;

    state = const AsyncValue.loading();
    try {
      final photoUrl = currentUser.photoUrl;

      if (photoUrl != null) {
        if (photoUrl.startsWith('http')) {
          await ref
              .read(accountRepositoryProvider)
              .deleteProfilePhoto(currentUser.id);
        } else {
          try {
            final file = File(photoUrl);
            if (await file.exists()) {
              await file.delete();
            }
          } catch (e) {
            AppLogger.error(e.toString());
          }
        }
      }

      final updatedUser = currentUser.copyWith(photoUrl: null);
      await updateProfile(updatedUser);
    } catch (e, st) {
      try {
        final updatedUser = currentUser.copyWith(photoUrl: null);
        await updateProfile(updatedUser);
      } catch (_) {}
      state = AsyncValue.error(e.toString(), st);
    }
  }
}
