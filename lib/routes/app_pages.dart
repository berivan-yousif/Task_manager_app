import 'package:get/get.dart';
import '../screens/splash_screen.dart';
import '../screens/home_screen.dart';
import '../screens/add_task_screen.dart';
import '../screens/task_details_screen.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = AppRoutes.SPLASH;

  static final routes = [
    GetPage(
      name: AppRoutes.SPLASH,
      page: () => const SplashScreen(),
      transition: Transition.fade,
    ),
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomeScreen(),
      transition: Transition.fadeIn,
    ),
    GetPage(
      name: AppRoutes.ADD_TASK,
      page: () => const AddTaskScreen(),
      transition: Transition.rightToLeft,
    ),
    GetPage(
      name: AppRoutes.TASK_DETAILS,
      page: () => const TaskDetailsScreen(),
      transition: Transition.rightToLeft,
    ),
  ];
}
