import 'package:dta_fetch_app/domain/model/device_model.dart';
import 'package:flutter/material.dart';



class DeviceCard extends StatelessWidget {
final DeviceModel device;
const DeviceCard({Key? key, required this.device}) : super(key: key);


String _formatGb(dynamic gb) {
if (gb == null) return 'Unknown';
return gb.toString();
}


@override
Widget build(BuildContext context) {
return Card(
child: Padding(
padding: const EdgeInsets.all(12.0),
child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
Text('${device.brand} ${device.model}', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
Text(device.osVersion)
]),
const SizedBox(height: 8),
Row(children: [
Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
const Text('Battery'),
Text(device.batteryPercentage != null ? '${device.batteryPercentage}%': 'Unknown')
]),
const SizedBox(width: 24),
Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
const Text('Storage (approx)'),
Text('Total: ${_formatGb(device.storageTotalBytes)}')
])
])
]),
),
);
}
}