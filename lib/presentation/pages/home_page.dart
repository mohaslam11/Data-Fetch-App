import 'package:dta_fetch_app/controllers/device_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../widgets/device_card.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final DeviceController c = Get.find();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Device Information'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Obx(() {
              if (c.loading.value) return const LinearProgressIndicator();
              return const SizedBox.shrink();
            }),
            const SizedBox(height: 20),
            Obx(() {
              if (c.device.value == null) {
                return const Center(child: Text('Fetching device info...'));
              }
              return DeviceCard(device: c.device.value!);
            }),
            const SizedBox(height: 12),
            Obx(() => c.error.value == null
                ? const SizedBox.shrink()
                : Text('Error: ${c.error.value}',
                    style: const TextStyle(color: Colors.red))),
          ],
        ),
      ),
    );
  }
}
