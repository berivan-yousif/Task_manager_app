import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'controllers/task_controller.dart';
import 'controllers/theme_controller.dart';
import 'controllers/language_controller.dart';
import 'routes/app_pages.dart';
import 'translations/app_translations.dart';
import 'services/notification_service.dart';

void main() async {
  // Initialize GetStorage
  await GetStorage.init();

  // Initialize Notifications
  await NotificationService().init();

  // Initialize controllers
  Get.put(TaskController());
  Get.put(ThemeController());
  Get.put(LanguageController());

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeController = Get.find<ThemeController>();
    final languageController = Get.find<LanguageController>();

    return Obx(
      () => GetMaterialApp(
        title: 'task_manager'.tr,
        debugShowCheckedModeBanner: false,
        theme: themeController.getTheme(),
        locale: languageController.locale,
        fallbackLocale: const Locale('en', 'US'),
        translations: AppTranslations(),
        initialRoute: AppPages.INITIAL,
        getPages: AppPages.routes,
      ),
    );
  }
}
