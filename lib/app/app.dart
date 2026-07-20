import 'package:flutter/material.dart';
import 'package:native_device_inspector/app/navigation/app_router.dart';

class NativeDeviceInspectorApp extends StatelessWidget {
  const NativeDeviceInspectorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Native Device Inspector',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routerConfig: AppRouter.router,

      //home: Container(),
    );
  }
}
