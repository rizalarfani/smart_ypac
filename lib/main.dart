import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'app/routes/app_pages.dart';
import 'app/services/notification_navigator.dart';
import 'app/services/notification_service.dart';

import 'injection.dart' as di;

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  di.init();
  await GetStorage.init();
  await Firebase.initializeApp();
  NotificationService.instance.setTapHandler(NotificationNavigator.handleTap);
  try {
    await NotificationService.instance.init();
  } catch (e) {
    // Kegagalan notifikasi tidak boleh menghalangi app dibuka.
    log('NotificationService.init gagal: $e', name: 'notification');
  }
  runApp(
    GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: "SMART YPAC",
      theme: ThemeData(useMaterial3: false),
      initialRoute: AppPages.initial,
      getPages: AppPages.routes,
    ),
  );
}
