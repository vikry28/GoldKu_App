import '../../../../core/utils/pagination_result.dart';
import '../entities/notification_entity.dart';

abstract class NotificationRepository {
  Stream<List<NotificationEntity>> watchNotifications(String userId);

  Future<PaginationResult<NotificationEntity>> getNotificationsPaginated(
    String userId, {
    int limit = 20,
    Object? lastDocument,
  });

  Future<void> addNotification(String userId, NotificationEntity notification);
  Future<void> markAsRead(String userId, String notificationId);
  Future<void> markAllAsRead(String userId);
  Future<void> deleteNotification(String userId, String notificationId);
}
