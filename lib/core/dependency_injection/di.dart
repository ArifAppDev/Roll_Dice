import 'package:get/get.dart';
import 'package:roll_dice/presentation/screen/roll_dice/roll_dice_controller/roll_dice_controller.dart';

class DependencyInjection extends Bindings {
  @override
  void dependencies() {
    // roll dice controller
    Get.lazyPut<RollDiceController>(() => RollDiceController());
  }
}
