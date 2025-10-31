class DeviceModel {
  final String brand;
  final String model;
  final String osVersion;
  final String storageTotalGB;
  final String storageFreeGB;
  final String batteryPercentage;

  // Optional fields for more precision (if you want bytes for calculation later)
  final int? storageTotalBytes;
  final int? storageFreeBytes;

  DeviceModel({
    required this.brand,
    required this.model,
    required this.osVersion,
    required this.storageTotalGB,
    required this.storageFreeGB,
    required this.batteryPercentage,
    this.storageTotalBytes,
    this.storageFreeBytes,
  });

  Map<String, dynamic> toJson() => {
        'brand': brand,
        'model': model,
        'osVersion': osVersion,
        'storageTotalGB': storageTotalGB,
        'storageFreeGB': storageFreeGB,
        'batteryPercentage': batteryPercentage,
        'storageTotalBytes': storageTotalBytes,
        'storageFreeBytes': storageFreeBytes,
      };

  @override
  String toString() => toJson().toString();
}
