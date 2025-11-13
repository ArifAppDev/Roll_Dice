import 'dart:math';

import 'package:get/get.dart';

class RollDiceController extends GetxController {
  var currentImg = 6.obs;

  void rollDice() {
    var randomImg = Random().nextInt(6) + 1;

    currentImg.value = randomImg;
  }
}
