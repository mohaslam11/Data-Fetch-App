import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:battery_plus/battery_plus.dart';
import 'package:disk_space_plus/disk_space_plus.dart';

class DeviceService {
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();
  final Battery _battery = Battery();

  Future<Map<String, dynamic>> fetchDeviceInfo() async {
    String brand = 'Unknown';
    String model = 'Unknown';
    String osVersion = 'Unknown';

    try {
      if (Platform.isAndroid) {
        final a = await _deviceInfo.androidInfo;
        brand = a.brand ?? 'Unknown';
        model = a.model ?? a.device ?? 'Unknown';
        osVersion = a.version.release ?? a.version.sdkInt?.toString() ?? 'Unknown';
      } else if (Platform.isIOS) {
        final i = await _deviceInfo.iosInfo;
        brand = 'Apple';
        model = i.utsname.machine ?? i.name ?? 'Unknown';
        osVersion = i.systemVersion ?? 'Unknown';
      }

      final batteryLevel = await _battery.batteryLevel;

      
      final total = await DiskSpacePlus.getTotalDiskSpace;
      final free = await DiskSpacePlus.getFreeDiskSpace;

      return {
        'brand': brand,
        'model': model,
        'osVersion': osVersion,
        'battery': batteryLevel,
        'storageTotalGB': total,
        'storageFreeGB': free,
      };
    } catch (e) {
      return {'error': e.toString()};
    }
  }
}
