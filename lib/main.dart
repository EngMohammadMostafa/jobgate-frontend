import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app.dart';
import 'injection_container.dart';

/// نقطة البداية الرئيسية للتطبيق
void main() async {
  // تأكد من تهيئة Flutter Bindings
  WidgetsFlutterBinding.ensureInitialized();

  // تهيئة Dependency Injection
  await initializeDependencies();

  // ضبط اتجاه الشاشة (Portrait فقط)
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // ضبط شريط الحالة
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: Colors.white,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // تشغيل التطبيق
  runApp(const JobGateApp());
}
