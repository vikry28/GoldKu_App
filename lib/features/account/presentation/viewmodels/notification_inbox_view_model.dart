import 'package:goldku_app/core/utils/logger.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../auth/presentation/viewmodels/auth_viewmodel.dart';
import '../../domain/entities/notification_entity.dart';
import 'account_di.dart';

part 'notification_inbox_view_model.g.dart';

@riverpod
class NotificationInboxViewModel extends _$NotificationInboxViewModel {
  Object? _lastDocument;
  bool _hasMore = true;
  bool _isLoadingMore = false;

  @override
  Future<List<NotificationEntity>> build() async {
    final userId = ref.watch(authViewModelProvider).asData?.value?.id;
    if (userId == null) return [];

    _lastDocument = null;
    _hasMore = true;

    final result = await ref
        .read(getNotificationsPaginatedUseCaseProvider)
        .execute(userId, limit: 20);

    _lastDocument = result.lastDocument;
    _hasMore = result.hasMore;

    return result.items;
  }

  bool get hasMore => _hasMore;
  bool get isLoadingMore => _isLoadingMore;

  Future<void> loadMore() async {
    if (_isLoadingMore || !_hasMore) return;

    final userId = ref.read(authViewModelProvider).asData?.value?.id;
    if (userId == null) return;

    _isLoadingMore = true;

    try {
      final result = await ref
          .read(getNotificationsPaginatedUseCaseProvider)
          .execute(userId, limit: 20, lastDocument: _lastDocument);

      _lastDocument = result.lastDocument;
      _hasMore = result.hasMore;

      final currentList = state.value ?? [];
      state = AsyncValue.data([...currentList, ...result.items]);
    } catch (e) {
      AppLogger.error(e.toString());
    } finally {
      _isLoadingMore = false;
    }
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => build());
  }

  Future<void> markAsRead(String notificationId) async {
    final userId = ref.read(authViewModelProvider).asData?.value?.id;
    if (userId == null) return;

    await ref.read(markAsReadUseCaseProvider).execute(userId, notificationId);

    state.whenData((list) {
      state = AsyncValue.data(
        list
            .map((n) => n.id == notificationId ? n.copyWith(isRead: true) : n)
            .toList(),
      );
    });
  }

  Future<void> markAllAsRead() async {
    final userId = ref.read(authViewModelProvider).asData?.value?.id;
    if (userId == null) return;

    await ref.read(markAllAsReadUseCaseProvider).execute(userId);

    state.whenData((list) {
      state = AsyncValue.data(
        list.map((n) => n.copyWith(isRead: true)).toList(),
      );
    });
  }

  Future<void> deleteNotification(String notificationId) async {
    final userId = ref.read(authViewModelProvider).asData?.value?.id;
    if (userId == null) return;

    await ref
        .read(deleteNotificationUseCaseProvider)
        .execute(userId, notificationId);

    state.whenData((list) {
      state = AsyncValue.data(
        list.where((n) => n.id != notificationId).toList(),
      );
    });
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
