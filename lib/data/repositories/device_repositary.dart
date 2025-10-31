import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:battery_plus/battery_plus.dart';
import 'package:storage_info/storage_info.dart';

class DeviceRepository {
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();
  final Battery _battery = Battery();
  final StorageInfo _storageInfo = StorageInfo();

  // ✅ Updated method name to match your controller (fetchDeviceData)
  Future<Map<String, dynamic>> fetchDeviceData() async {
    String brand = 'Unknown';
    String model = 'Unknown';
    String osVersion = 'Unknown';

    try {
      // 🔹 Device Info
      if (Platform.isAndroid) {
        final androidInfo = await _deviceInfo.androidInfo;
        brand = androidInfo.brand ?? 'Unknown';
        model = androidInfo.model ?? androidInfo.device ?? 'Unknown';
        osVersion = androidInfo.version.release ?? 'Unknown';
      } else if (Platform.isIOS) {
        final iosInfo = await _deviceInfo.iosInfo;
        brand = 'Apple';
        model = iosInfo.utsname.machine ?? iosInfo.name ?? 'Unknown';
        osVersion = iosInfo.systemVersion ?? 'Unknown';
      }

      // 🔹 Battery Info
      final batteryLevel = await _battery.batteryLevel;

      // 🔹 Storage Info
      final totalBytes = await _storageInfo.getStorageTotalSpace();
      final freeBytes = await _storageInfo.getStorageFreeSpace();

      final totalGB = (totalBytes / (1024 * 1024 * 1024)).toStringAsFixed(1);
      final freeGB = (freeBytes / (1024 * 1024 * 1024)).toStringAsFixed(1);

      return {
        'brand': brand,
        'model': model,
        'osVersion': osVersion,
        'battery': batteryLevel, // ✅ Keep simple to match controller
        'storageTotalGB': '$totalGB GB',
        'storageFreeGB': '$freeGB GB',
      };
    } catch (e) {
      return {'error': e.toString()};
    }
  }
}
