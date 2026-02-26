import 'package:get/get.dart';
import 'package:wifi_mouse/app/view/touchpad_screen.dart';
import 'package:wifi_mouse/app/view/keyboard_screen.dart';
import 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = AppRoutes.TOUCHPAD;

  static final routes = [
    GetPage(
      name: AppRoutes.TOUCHPAD,
      page: () => const TouchpadScreen(),
    ),
    GetPage(
      name: AppRoutes.KEYBOARD,
      page: () => const KeyboardScreen(),
    ),
  ];
}
