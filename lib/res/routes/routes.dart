import 'package:get/get.dart';
import 'package:lg_task2/res/routes/routes_name.dart';
import '../../pages/home_page.dart';
import '../../pages/setting_page.dart';
import '../../pages/splash_screen.dart';

class Routes {
  static appRoutes() => [
    GetPage(
        name: RoutesName.splashPage,
        page: () => const SplashScreen(),
        transition: Transition.leftToRightWithFade,
        transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: RoutesName.homePage,
      page: () => const HomePage(),
      transition: Transition.leftToRightWithFade,
      transitionDuration: const Duration(milliseconds: 500),
    ),
    GetPage(
      name: RoutesName.settingPage,
      page: () => const SettingPage(),
      transition: Transition.leftToRightWithFade,
      transitionDuration: const Duration(milliseconds: 500),
    ),

  ];
}