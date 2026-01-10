import 'package:goldku_app/core/utils/logger.dart';
import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  static Future<void> requestAllPermissions() async {
    AppLogger.info('Requesting all app permissions...');

    // Request primary permissions used by the app
    final Map<Permission, PermissionStatus> statuses = await [
      Permission.camera,
      Permission.storage,
      Permission.photos,
      Permission.notification,
    ].request();

    statuses.forEach((permission, state) {
      if (state.isGranted) {
        AppLogger.info('${permission.toString()} granted');
      } else if (state.isDenied) {
        AppLogger.info('${permission.toString()} denied');
      } else if (state.isPermanentlyDenied) {
        AppLogger.info('${permission.toString()} permanently denied');
      }
    });
  }

  static Future<bool> isCameraGranted() async {
    return await Permission.camera.isGranted;
  }

  static Future<bool> isStorageGranted() async {
    return await Permission.storage.isGranted ||
        await Permission.photos.isGranted;
  }
}
