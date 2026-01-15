import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notifications_view_model.g.dart';

@riverpod
class NotificationsViewModel extends _$NotificationsViewModel {
  @override
  Map<String, bool> build() {
    // Initial notifications state (could be fetched from local storage or server)
    return {
      'push': true,
      'email': false,
      'sms': true,
      'transaction': true,
      'price': true,
    };
  }

  void toggleNotification(String key) {
    state = {...state, key: !state[key]!};
    // Save to server or local storage here
  }
}
