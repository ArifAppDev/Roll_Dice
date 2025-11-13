import 'package:flutter/material.dart';

import 'package:get/instance_manager.dart';
import 'package:get/state_manager.dart';

import 'package:roll_dice/presentation/screen/roll_dice/roll_dice_controller/roll_dice_controller.dart';
import 'package:roll_dice/presentation/widget/my_button.dart';

class RollDiceScreen extends StatelessWidget {
  const RollDiceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // get access the controller's fuctionlity
    final diceConroller = Get.find<RollDiceController>();
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Obx(() {
              return Image.asset(
                "assets/images/dice${diceConroller.currentImg.value}.png",
                height: 200,
                width: 200,
              );
            }),
            const SizedBox(height: 50),
            // custom Button
            GestureDetector(
              onTap: () {
                diceConroller.rollDice();

                if (diceConroller.currentImg.value == 6) {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(content: Text('You got number 6'));
                    },
                  );
                }
              },
              child: MyButton(text: 'Roll Dice'),
            ),
          ],
        ),
      ),
    );
  }
}
