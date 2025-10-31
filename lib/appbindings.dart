import 'package:dta_fetch_app/controllers/device_controller.dart';
import 'package:dta_fetch_app/data/repositories/device_repositary.dart' as repo;
import 'package:dta_fetch_app/data/services/device_service.dart' as service;
import 'package:get/get.dart';

class AppBindings extends Bindings {
  @override
  void dependencies() {
    
    Get.put(service.DeviceService());
    
    
    Get.put(repo.DeviceRepository());
    
    Get.put(DeviceController(Get.find()));
  }
}
