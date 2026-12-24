import '../../domain/entities/notification_entity.dart';

class NotificationInboxState {
  final List<NotificationEntity> notifications;
  final bool isLoading;
  final bool hasMore;
  final Object? lastDocument;
  final String? errorMessage;

  NotificationInboxState({
    this.notifications = const [],
    this.isLoading = false,
    this.hasMore = true,
    this.lastDocument,
    this.errorMessage,
  });

  NotificationInboxState copyWith({
    List<NotificationEntity>? notifications,
    bool? isLoading,
    bool? hasMore,
    Object? lastDocument,
    String? errorMessage,
  }) {
    return NotificationInboxState(
      notifications: notifications ?? this.notifications,
      isLoading: isLoading ?? this.isLoading,
      hasMore: hasMore ?? this.hasMore,
      lastDocument: lastDocument ?? this.lastDocument,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
