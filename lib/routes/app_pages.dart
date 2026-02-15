import 'package:get/get.dart';
import 'package:visit_tracking_app/views/home_screen.dart';
import 'package:visit_tracking_app/views/login_screen.dart';
import 'package:visit_tracking_app/views/profile_screen.dart';
import 'package:visit_tracking_app/views/questionnaire_screen.dart';
import 'package:visit_tracking_app/views/register_screen.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.HOME;

  static final routes = [
    GetPage(
      name: _Paths.LOGIN,
      page: () => LoginScreen(),
    ),
    GetPage(
      name: _Paths.REGISTER,
      page: () => RegisterScreen(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeScreen(),
    ),
    GetPage(
      name: _Paths.PROFILE,
      page: () => const ProfileScreen(),
    ),
    GetPage(
      name: _Paths.QUESTIONNAIRE,
      page: () => QuestionnaireScreen(questionnaire: Get.arguments),
    ),
  ];
}
