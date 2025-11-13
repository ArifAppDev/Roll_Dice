import 'package:get/get.dart';
import 'package:roll_dice/presentation/screen/roll_dice/roll_dice.dart';
import 'package:roll_dice/presentation/screen/splash_screen/splash_screen.dart';

class AppRoutes {
  static const String splashscreen = '/splashscreen';
  static const String rolldicescreen = '/rolldicescreen';

  static List<GetPage> routes = [
    GetPage(name: splashscreen, page: () => SplashScreen()),
    GetPage(name: rolldicescreen, page: () => RollDiceScreen()),
  ];
}
