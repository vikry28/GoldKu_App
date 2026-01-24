import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/account_repository_impl.dart';
import '../../data/datasources/account_remote_data_source.dart';
import '../../domain/repositories/account_repository.dart';
import '../../domain/usecases/account_usecases.dart';
import '../../domain/usecases/notification_usecases.dart';
import '../../domain/repositories/notification_repository.dart';
import '../../data/repositories/firebase_notification_repository.dart';
import 'package:goldku_app/core/services/notification_service.dart';

part 'account_di.g.dart';

@riverpod
FirebaseFirestore firestore(Ref ref) {
  return FirebaseFirestore.instance;
}

@riverpod
AccountRemoteDataSource accountRemoteDataSource(Ref ref) {
  return AccountRemoteDataSourceImpl(ref.watch(firestoreProvider));
}

@riverpod
AccountRepository accountRepository(Ref ref) {
  return AccountRepositoryImpl(ref.watch(accountRemoteDataSourceProvider));
}

@riverpod
GetUserProfileUseCase getUserProfileUseCase(Ref ref) {
  final repository = ref.watch(accountRepositoryProvider);
  return GetUserProfileUseCase(repository);
}

@riverpod
UpdateUserProfileUseCase updateUserProfileUseCase(Ref ref) {
  final repository = ref.watch(accountRepositoryProvider);
  return UpdateUserProfileUseCase(repository);
}

@riverpod
DeleteAccountUseCase deleteAccountUseCase(Ref ref) {
  final repository = ref.watch(accountRepositoryProvider);
  return DeleteAccountUseCase(repository);
}

@riverpod
UploadProfilePhotoUseCase uploadProfilePhotoUseCase(Ref ref) {
  final repository = ref.watch(accountRepositoryProvider);
  return UploadProfilePhotoUseCase(repository);
}

@riverpod
DeleteProfilePhotoUseCase deleteProfilePhotoUseCase(Ref ref) {
  final repository = ref.watch(accountRepositoryProvider);
  return DeleteProfilePhotoUseCase(repository);
}

@riverpod
NotificationRepository notificationRepository(Ref ref) {
  return FirebaseNotificationRepository(
    firestore: ref.watch(firestoreProvider),
  );
}

@riverpod
WatchNotificationsUseCase watchNotificationsUseCase(Ref ref) {
  final repository = ref.watch(notificationRepositoryProvider);
  return WatchNotificationsUseCase(repository);
}

@riverpod
GetNotificationsPaginatedUseCase getNotificationsPaginatedUseCase(Ref ref) {
  final repository = ref.watch(notificationRepositoryProvider);
  return GetNotificationsPaginatedUseCase(repository);
}

@riverpod
MarkAsReadUseCase markAsReadUseCase(Ref ref) {
  final repository = ref.watch(notificationRepositoryProvider);
  return MarkAsReadUseCase(repository);
}

@riverpod
MarkAllAsReadUseCase markAllAsReadUseCase(Ref ref) {
  final repository = ref.watch(notificationRepositoryProvider);
  return MarkAllAsReadUseCase(repository);
}

@riverpod
DeleteNotificationUseCase deleteNotificationUseCase(Ref ref) {
  final repository = ref.watch(notificationRepositoryProvider);
  return DeleteNotificationUseCase(repository);
}

@riverpod
AddNotificationUseCase addNotificationUseCase(Ref ref) {
  final repository = ref.watch(notificationRepositoryProvider);
  final notificationService = ref.watch(notificationServiceProvider);

  return AddNotificationUseCase(
    repository,
    localNotify: notificationService.showLocalNotification,
  );
}
