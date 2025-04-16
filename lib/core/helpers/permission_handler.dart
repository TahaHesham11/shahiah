import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  /// Requests a single permission and returns its status.
  static Future<PermissionStatus> requestPermission(
          Permission permission) async =>
      await permission.request();

  /// Requests multiple permissions and returns their statuses.
  static Future<Map<Permission, PermissionStatus>> requestPermissions(
          List<Permission> permissions) async =>
      await permissions.request();

  /// Checks if a permission is granted.
  static Future<bool> isPermissionGranted(Permission permission) async =>
      await permission.status.isGranted;

  /// Requests notification permission.
  static Future<PermissionStatus> requestNotification() async =>
      await Permission.notification.request();

  /// Requests location permission.
  static Future<PermissionStatus> requestLocation() async =>
      await Permission.location.request();

  /// Requests camera permission.
  static Future<PermissionStatus> requestCamera() async =>
      await Permission.camera.request();

  static Future<PermissionStatus> requestCalendarWriteOnly() async =>
      await Permission.calendarWriteOnly.request();
  static Future<PermissionStatus> requestCalendarFullAccess() async =>
      await Permission.calendarFullAccess.request();
  static Future<PermissionStatus> requestContacts() async =>
      await Permission.contacts.request();
  static Future<PermissionStatus> requestMediaLibrary() async =>
      await Permission.mediaLibrary.request();
  static Future<PermissionStatus> requestMicrophone() async =>
      await Permission.microphone.request();
  static Future<PermissionStatus> requestPhotos() async =>
      await Permission.photos.request();
  static Future<PermissionStatus> requestPhotosAddOnly() async =>
      await Permission.photosAddOnly.request();
  static Future<PermissionStatus> requestReminders() async =>
      await Permission.reminders.request();
  static Future<PermissionStatus> requestSensors() async =>
      await Permission.sensors.request();
  static Future<PermissionStatus> requestSms() async =>
      await Permission.sms.request();
  static Future<PermissionStatus> requestSpeech() async =>
      await Permission.speech.request();
  static Future<PermissionStatus> requestStorage() async =>
      await Permission.storage.request();
  static Future<PermissionStatus> requestIgnoreBatteryOptimizations() async =>
      await Permission.ignoreBatteryOptimizations.request();
  static Future<PermissionStatus> requestAccessMediaLocation() async =>
      await Permission.accessMediaLocation.request();
  static Future<PermissionStatus> requestActivityRecognition() async =>
      await Permission.activityRecognition.request();
  static Future<PermissionStatus> requestUnknown() async =>
      await Permission.unknown.request();
  static Future<PermissionStatus> requestManageExternalStorage() async =>
      await Permission.manageExternalStorage.request();
  static Future<PermissionStatus> requestSystemAlertWindow() async =>
      await Permission.systemAlertWindow.request();
  static Future<PermissionStatus> requestRequestInstallPackages() async =>
      await Permission.requestInstallPackages.request();
  static Future<PermissionStatus> requestAppTrackingTransparency() async =>
      await Permission.appTrackingTransparency.request();
  static Future<PermissionStatus> requestCriticalAlerts() async =>
      await Permission.criticalAlerts.request();
  static Future<PermissionStatus> requestAccessNotificationPolicy() async =>
      await Permission.accessNotificationPolicy.request();
  static Future<PermissionStatus> requestBluetoothScan() async =>
      await Permission.bluetoothScan.request();
  static Future<PermissionStatus> requestBluetoothAdvertise() async =>
      await Permission.bluetoothAdvertise.request();
  static Future<PermissionStatus> requestBluetoothConnect() async =>
      await Permission.bluetoothConnect.request();
  static Future<PermissionStatus> requestNearbyWifiDevices() async =>
      await Permission.nearbyWifiDevices.request();
  static Future<PermissionStatus> requestVideos() async =>
      await Permission.videos.request();
  static Future<PermissionStatus> requestAudio() async =>
      await Permission.audio.request();
  static Future<PermissionStatus> requestScheduleExactAlarm() async =>
      await Permission.scheduleExactAlarm.request();
  static Future<PermissionStatus> requestSensorsAlways() async =>
      await Permission.sensorsAlways.request();
  static Future<PermissionStatus> requestAssistant() async =>
      await Permission.assistant.request();
  static Future<PermissionStatus> requestBackgroundRefresh() async =>
      await Permission.backgroundRefresh.request();
}
