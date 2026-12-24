import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:goldku_app/core/services/notification_service.dart';

part 'notifications_view_model.g.dart';

@riverpod
class NotificationsViewModel extends _$NotificationsViewModel {
  @override
  Map<String, bool> build() {
    return {
      'push': true,
      'email': false,
      'sms': true,
      'transaction': true,
      'price': true,
      'education': true,
      'promo': true,
    };
  }

  Future<void> toggleNotification(String key) async {
    final newValue = !state[key]!;
    state = {...state, key: newValue};

    final notifier = ref.read(notificationServiceProvider);

    // Sync with FCM Topics
    switch (key) {
      case 'price':
        if (newValue) {
          await notifier.subscribeToTopic(NotificationService.topicMarket);
        } else {
          await notifier.unsubscribeFromTopic(NotificationService.topicMarket);
        }
        break;
      case 'education':
        if (newValue) {
          await notifier.subscribeToTopic(NotificationService.topicEducation);
        } else {
          await notifier.unsubscribeFromTopic(
            NotificationService.topicEducation,
          );
        }
        break;
      case 'promo':
        if (newValue) {
          await notifier.subscribeToTopic(NotificationService.topicPromos);
        } else {
          await notifier.unsubscribeFromTopic(NotificationService.topicPromos);
        }
        break;
    }
    // Save to server or local storage if needed
  }
}
