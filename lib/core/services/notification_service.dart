import 'dart:async';
import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:goldku_app/core/utils/logger.dart';
import 'package:goldku_app/features/auth/data/repositories/firebase_auth_repository.dart';
import 'package:goldku_app/core/router/app_router.dart';
import 'package:goldku_app/core/services/permission_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Top-level background message handler
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  AppLogger.info("Handling a background message: ${message.messageId}");
}

class NotificationService {
  Ref? _ref;
  final FirebaseMessaging _messaging = FirebaseMessaging.instance;
  final FlutterLocalNotificationsPlugin _localNotificationsControl =
      FlutterLocalNotificationsPlugin();

  static final NotificationService _instance = NotificationService._();
  static NotificationService get instance => _instance;

  NotificationService._();

  void setRef(Ref ref) {
    _ref = ref;
  }

  static const String channelTransactions = 'transactions';
  static const String channelMarket = 'market_updates';
  static const String channelSecurity = 'account_security';
  static const String channelEducation = 'education_engagement';

  // Topics
  static const String topicMarket = 'market_updates';
  static const String topicEducation = 'education_updates';
  static const String topicPromos = 'promotions';

  Future<void> init() async {
    // 1. Request Permissions via PermissionService
    await PermissionService.requestNotificationPermission();

    // 2. Initialize Local Notifications
    await _initLocalNotifications();

    // 3. Handle Foreground Messages
    FirebaseMessaging.onMessage.listen(_showForegroundNotification);

    // 4. Handle Background Messages
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

    // 5. Handle Notification Clicks (App opened from terminated or background)
    FirebaseMessaging.onMessageOpenedApp.listen(_onNotificationTap);

    // 6. Check Initial Message
    RemoteMessage? initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _onNotificationTap(initialMessage);
    }

    // 7. Token Management
    _setupTokenListener();
  }

  Future<void> _initLocalNotifications() async {
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/launcher_icon');

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsIOS,
        );

    await _localNotificationsControl.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (NotificationResponse response) {
        if (response.payload != null) {
          final Map<String, dynamic> data = json.decode(response.payload!);
          _handleDataNavigation(data);
        }
      },
    );

    // Create Android Channels
    _createAndroidChannels();
  }

  void _createAndroidChannels() async {
    final androidPlugin = _localNotificationsControl
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    if (androidPlugin != null) {
      // Transactions Channel
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          channelTransactions,
          'Transactions',
          description: 'Notifications for buy, sell, top-up, and withdrawals',
          importance: Importance.max,
          playSound: true,
          enableVibration: true,
        ),
      );

      // Market Updates Channel
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          channelMarket,
          'Market & Price Updates',
          description: 'Notifications for gold price alerts and daily trends',
          importance: Importance.max, // Increased for visibility
          playSound: true,
          enableVibration: true,
        ),
      );

      // Security Channel
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          channelSecurity,
          'Security & Account',
          description:
              'Notifications for security alerts and verification status',
          importance: Importance.max, // Increased for visibility
          playSound: true,
          enableVibration: true,
        ),
      );

      // Education & Engagement Channel
      await androidPlugin.createNotificationChannel(
        const AndroidNotificationChannel(
          channelEducation,
          'Learning & Offers',
          description: 'Notifications for new articles and promotions',
          importance: Importance.high, // Increased for visibility
          playSound: true,
        ),
      );
    }
  }

  Future<void> showLocalNotification({
    required String title,
    required String body,
    String? channelId,
    Map<String, dynamic>? data,
  }) async {
    const androidDetails = AndroidNotificationDetails(
      channelTransactions,
      'Transactions',
      importance: Importance.max,
      priority: Priority.high,
      showWhen: true,
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotificationsControl.show(
      id: int.fromEnvironment('notification_id'),
      title: title,
      body: body,
      notificationDetails: details,
      payload: data != null ? json.encode(data) : null,
    );
  }

  Future<void> _showForegroundNotification(RemoteMessage message) async {
    RemoteNotification? notification = message.notification;
    AndroidNotification? android = message.notification?.android;

    if (notification != null) {
      String channelId = message.data['channel_id'] ?? channelTransactions;

      await _localNotificationsControl.show(
        id: int.fromEnvironment('notification_id'),
        title: notification.title,
        body: notification.body,
        notificationDetails: NotificationDetails(
          android: AndroidNotificationDetails(
            channelId,
            channelId.replaceAll('_', ' ').toUpperCase(),
            importance: Importance.max,
            priority: Priority.high,
            icon: android?.smallIcon ?? '@mipmap/launcher_icon',
          ),
          iOS: const DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        payload: json.encode(message.data),
      );
    }
  }

  void _onNotificationTap(RemoteMessage message) {
    _handleDataNavigation(message.data);
  }

  void _handleDataNavigation(Map<String, dynamic> data) {
    AppLogger.info("Notification data: $data");
    if (_ref == null) {
      AppLogger.warning("NotificationService: Ref is not set. Can't navigate.");
      return;
    }
    final router = _ref!.read(appRouterProvider);

    final type = data['type'] as String?;

    switch (type) {
      case 'transaction':
      case 'withdrawal':
      case 'topup':
      case 'receipt':
        router.push('/transaction-history');
        break;
      case 'price_alert':
      case 'volatility':
      case 'market_update':
        router.push('/portfolio');
        break;
      case 'goal_progress':
      case 'goal_reached':
        // Navigation could be optimized further if goals has specific IDs in URL
        router.push('/portfolio');
        break;
      case 'education':
      case 'new_article':
      case 'ai_recommendation':
        router.push('/education');
        break;
      case 'security':
      case 'new_device':
      case 'password_change':
        router.push('/security');
        break;
      case 'verification_status':
        router.push('/account');
        break;
      case 'promo':
      case 'campaign':
        router.push('/');
        break;
      default:
        if (data.containsKey('channel_id')) {
          router.push('/');
        }
    }
  }

  Future<void> subscribeToTopic(String topic) async {
    try {
      await _messaging.subscribeToTopic(topic);
      AppLogger.info("Subscribed to topic: $topic");
    } catch (e) {
      AppLogger.error("Failed to subscribe to topic: $topic", e);
    }
  }

  Future<void> unsubscribeFromTopic(String topic) async {
    try {
      await _messaging.unsubscribeFromTopic(topic);
      AppLogger.info("Unsubscribed from topic: $topic");
    } catch (e) {
      AppLogger.error("Failed to unsubscribe from topic: $topic", e);
    }
  }

  void _setupTokenListener() {
    _messaging.getToken().then((token) {
      if (token != null) {
        _updateTokenOnServer(token);
      }
    });

    _messaging.onTokenRefresh.listen(_updateTokenOnServer);
  }

  void _updateTokenOnServer(String token) {
    AppLogger.info("FCM Token: $token");
    if (_ref == null) return;
    try {
      final authRepository = _ref!.read(authRepositoryProvider);
      if (authRepository.currentUser != null) {
        authRepository.updateFcmToken(token);
      }
    } catch (e) {
      AppLogger.error("Failed to update token on server", e);
    }
  }
}

final notificationServiceProvider = Provider<NotificationService>((ref) {
  NotificationService.instance.setRef(ref);
  return NotificationService.instance;
});
