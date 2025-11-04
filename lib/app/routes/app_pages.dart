import 'package:get/get.dart';

import '../modules/splash/views/splash_view.dart';
import '../modules/home/views/home_view.dart';
import '../modules/add_task/views/add_task_view.dart';
import '../modules/task_detail/views/task_detail_view.dart';
import '../modules/calendar/views/calendar_view.dart';
import '../modules/splash/bindings/splash_binding.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/add_task/bindings/add_task_binding.dart';
import '../modules/task_detail/bindings/task_detail_binding.dart';
import '../modules/calendar/bindings/calendar_binding.dart';

abstract class Routes {
  static const String splash = '/';
  static const String home = '/home';
  static const String addTask = '/add-task';
  static const String taskDetail = '/task-detail';
  static const String calendar = '/calendar';
}

class AppPages {
  AppPages._();

  static final routes = <GetPage<dynamic>>[
    GetPage(
      name: Routes.splash,
      page: () => const SplashView(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: Routes.home,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: Routes.addTask,
      page: () => const AddTaskView(),
      binding: AddTaskBinding(),
    ),
    GetPage(
      name: Routes.taskDetail,
      page: () => const TaskDetailView(),
      binding: TaskDetailBinding(),
    ),
    GetPage(
      name: Routes.calendar,
      page: () => const CalendarView(),
      binding: CalendarBinding(),
    ),
  ];
}


