import 'package:goldku_app/core/utils/logger.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';

class PermissionService {
  static Future<void> requestAllPermissions() async {
    AppLogger.info('Requesting all app permissions...');

    if (Platform.isAndroid) {
      final deviceInfo = DeviceInfoPlugin();
      final androidInfo = await deviceInfo.androidInfo;

      if (androidInfo.version.sdkInt >= 33) {
        // Android 13+ (API 33)
        await [
          Permission.camera,
          Permission.photos,
          Permission.videos,
          Permission.notification,
        ].request();
      } else {
        // Android 12 and below
        await [Permission.camera, Permission.storage].request();
      }
    } else if (Platform.isIOS) {
      // iOS
      await [
        Permission.camera,
        Permission.photos,
        Permission.notification,
      ].request();
    }

    // Always trigger FCM request to ensure token registration
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );
  }

  static Future<bool> requestNotificationPermission() async {
    final FirebaseMessaging messaging = FirebaseMessaging.instance;
    NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
      provisional: false,
    );

    if (settings.authorizationStatus == AuthorizationStatus.authorized) {
      AppLogger.info('Notification permission granted');
      return true;
    } else if (settings.authorizationStatus ==
        AuthorizationStatus.provisional) {
      AppLogger.info('Provisional notification permission granted');
      return true;
    } else {
      AppLogger.warning('Notification permission denied');
      return false;
    }
  }

  static Future<bool> requestCameraPermission() async {
    final status = await Permission.camera.request();
    if (status.isGranted) {
      AppLogger.info('Camera permission granted');
      return true;
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
    }
    return false;
  }

  static Future<bool> isCameraGranted() async {
    return await Permission.camera.isGranted;
  }

  static Future<bool> isStorageGranted() async {
    if (await Permission.storage.isGranted) return true;
    if (await Permission.photos.isGranted) return true;
    return false;
  }

  static Future<bool> requestStoragePermission() async {
    // For saving reports to app-specific directories, we actually don't need permission on Android 10+.
    // But we'll request it for compatibility or if saving to public folders.

    if (Platform.isAndroid) {
      final deviceInfo = DeviceInfoPlugin();
      final androidInfo = await deviceInfo.androidInfo;

      if (androidInfo.version.sdkInt >= 33) {
        // On Android 13+, for PDF/CSV we don't strictly need READ_MEDIA_IMAGES.
        // Usually, app-specific storage is fine without any permission.
        AppLogger.info('Android 13+: Skipping legacy storage permission');
        return true;
      }
    }

    AppLogger.info('Requesting storage permission...');
    final status = await Permission.storage.request();

    if (status.isGranted) {
      AppLogger.info('Storage permission granted');
      return true;
    } else if (status.isPermanentlyDenied) {
      AppLogger.error('Storage permission permanently denied. Open settings.');
      await openAppSettings();
    }

    return false;
  }
}
