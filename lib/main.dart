import 'package:doan_cuoiky_webgiay/controllers/navigation_controller.dart';
import 'package:doan_cuoiky_webgiay/firebase_options.dart';
import 'package:doan_cuoiky_webgiay/utils/app_themes.dart';
import 'package:doan_cuoiky_webgiay/utils/firestore_data_seeder.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'controllers/theme_controller.dart';
import 'view/splash_screen.dart';
import 'controllers/auth_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await GetStorage.init();
  Get.put(ThemeController());
  Get.put(AuthController());
  Get.put(NavigationController());

  await FirestoreDataSeeder.createNewFootwearData();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    return GetMaterialApp(
      debugShowMaterialGrid: false,
      title: 'Shop bán giày',
      theme: AppThemes.light,
      darkTheme: AppThemes.dark,
      themeMode: themeController.theme,
      debugShowCheckedModeBanner: false,
      defaultTransition: Transition.fade,
      home: SplashScreen(),
    );
  }
}
