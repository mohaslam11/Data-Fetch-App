import 'package:dta_fetch_app/appbindings.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'routes.dart';


void main() async {
WidgetsFlutterBinding.ensureInitialized();
runApp(const DeviceInfoApp());
}


class DeviceInfoApp extends StatelessWidget {
const DeviceInfoApp({Key? key}) : super(key: key);


@override
Widget build(BuildContext context) {
return GetMaterialApp(
title: 'Device Info Demo',
initialBinding: AppBindings(),
initialRoute: Routes.home,
getPages: Routes.pages,
debugShowCheckedModeBanner: false,
theme: ThemeData.light().copyWith(
appBarTheme: const AppBarTheme(elevation: 0.5, centerTitle: true),
),
);
}
}