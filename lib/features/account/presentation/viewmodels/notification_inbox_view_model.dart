import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../domain/entities/notification_entity.dart';
import 'account_di.dart';

part 'notification_inbox_view_model.g.dart';

@riverpod
class NotificationInboxViewModel extends _$NotificationInboxViewModel {
  @override
  Stream<List<NotificationEntity>> build() {
    final userId = ref.watch(authViewModelProvider).asData?.value?.id;
    if (userId == null) return Stream.value([]);

    return ref.watch(watchNotificationsUseCaseProvider).execute(userId);
  }

  Future<void> markAsRead(String notificationId) async {
    final userId = ref.read(authViewModelProvider).asData?.value?.id;
    if (userId == null) return;

    await ref.read(markAsReadUseCaseProvider).execute(userId, notificationId);
  }

  Future<void> markAllAsRead() async {
    final userId = ref.read(authViewModelProvider).asData?.value?.id;
    if (userId == null) return;

    await ref.read(markAllAsReadUseCaseProvider).execute(userId);
  }

  Future<void> deleteNotification(String notificationId) async {
    final userId = ref.read(authViewModelProvider).asData?.value?.id;
    if (userId == null) return;

    await ref
        .read(deleteNotificationUseCaseProvider)
        .execute(userId, notificationId);
  }
}

@riverpod
int unreadNotificationsCount(Ref ref) {
  final notificationsAsync = ref.watch(notificationInboxViewModelProvider);
  return notificationsAsync.maybeWhen(
    data: (list) => list.where((n) => !n.isRead).length,
    orElse: () => 0,
  );
}
