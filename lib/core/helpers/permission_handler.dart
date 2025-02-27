import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  /// Requests a single permission and returns its status.
  static Future<PermissionStatus> requestPermission(Permission permission) async {
    final status = await permission.request();
    return status;
  }

  /// Requests multiple permissions and returns their statuses.
  static Future<Map<Permission, PermissionStatus>> requestPermissions(List<Permission> permissions) async {
    final statuses = await permissions.request();
    return statuses;
  }

  /// Checks if a permission is granted.
  static Future<bool> isPermissionGranted(Permission permission) async {
    return await permission.status.isGranted;
  }

  /// Opens the app settings to allow the user to grant permissions manually.
  static Future<bool> openAppSettings() async {
    return await openAppSettings();
  }

  /// Requests notification permission.
  static Future<PermissionStatus> requestNotificationPermission() async {
    return await Permission.notification.request();
  }

  /// Requests location permission.
  static Future<PermissionStatus> requestLocationPermission() async {
    return await Permission.location.request();
  }
}
