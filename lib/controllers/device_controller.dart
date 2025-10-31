import 'package:dta_fetch_app/data/repositories/device_repositary.dart';

import 'package:dta_fetch_app/domain/model/device_model.dart';
import 'package:get/get.dart';

class DeviceController extends GetxController {
  final DeviceRepository _repo;

  DeviceController(this._repo);

  var loading = false.obs;
  var device = Rxn<DeviceModel>();
  var error = RxnString();

  @override
  void onInit() {
    super.onInit();
    fetchLocalDevice();
  }

  Future<void> fetchLocalDevice() async {
    loading.value = true;
    try {
      final data = await _repo.fetchDeviceData();
      device.value = DeviceModel(
        brand: data['brand'],
        model: data['model'],
        osVersion: data['osVersion'],
        storageTotalGB: data['storageTotalGB'],
        storageFreeGB: data['storageFreeGB'],
       batteryPercentage: int.tryParse(data['battery'].toString())?.toString() ?? '0',

      );
    } catch (e) {
      error.value = e.toString();
    } finally {
      loading.value = false;
    }
  }
}
