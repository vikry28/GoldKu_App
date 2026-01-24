import '../../../../core/utils/pagination_result.dart';
import '../entities/notification_entity.dart';
import '../repositories/notification_repository.dart';

class GetNotificationsPaginatedUseCase {
  final NotificationRepository repository;
  GetNotificationsPaginatedUseCase(this.repository);

  Future<PaginationResult<NotificationEntity>> execute(
    String userId, {
    int limit = 20,
    Object? lastDocument,
  }) {
    return repository.getNotificationsPaginated(
      userId,
      limit: limit,
      lastDocument: lastDocument,
    );
  }
}

class WatchNotificationsUseCase {
  final NotificationRepository repository;
  WatchNotificationsUseCase(this.repository);

  Stream<List<NotificationEntity>> execute(String userId) {
    return repository.watchNotifications(userId);
  }
}

class MarkAsReadUseCase {
  final NotificationRepository repository;
  MarkAsReadUseCase(this.repository);

  Future<void> execute(String userId, String notificationId) {
    return repository.markAsRead(userId, notificationId);
  }
}

class MarkAllAsReadUseCase {
  final NotificationRepository repository;
  MarkAllAsReadUseCase(this.repository);

  Future<void> execute(String userId) {
    return repository.markAllAsRead(userId);
  }
}

class DeleteNotificationUseCase {
  final NotificationRepository repository;
  DeleteNotificationUseCase(this.repository);

  Future<void> execute(String userId, String notificationId) {
    return repository.deleteNotification(userId, notificationId);
  }
}

class AddNotificationUseCase {
  final NotificationRepository repository;
  final Future<void> Function({
    required String title,
    required String body,
    Map<String, dynamic>? data,
  })?
  localNotify;

  AddNotificationUseCase(this.repository, {this.localNotify});

  Future<void> execute(
    String userId, {
    required String title,
    required String body,
    required NotificationType type,
    Map<String, dynamic>? data,
  }) {
    final notification = NotificationEntity(
      id: '', // Firestore will generate
      title: title,
      body: body,
      timestamp: DateTime.now(),
      type: type,
      data: data,
    );
    final result = repository.addNotification(userId, notification);

    // Trigger local notification for immediate feedback
    localNotify?.call(title: title, body: body, data: data);

    return result;
  }
}
