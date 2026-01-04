import 'package:flutter/material.dart';
import 'dart:math';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  int activeDiceImage1 = 1;
  int activeDiceImage2 = 2;

  void rollDice() async {
    // Play sound
    setState(() {
      activeDiceImage1 = randomizer.nextInt(6) + 1;
      activeDiceImage2 = randomizer.nextInt(6) + 1;
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/dice-$activeDiceImage1.png',
              width: 200.0,
            ),
            Image.asset(
              'assets/images/dice-$activeDiceImage2.png',
              width: 200.0,
            ),
          ],
        ),
        ElevatedButton(
          style: TextButton.styleFrom(
            padding: EdgeInsets.all(20.0),
            textStyle: TextStyle(fontSize: 30.0),
            foregroundColor: const Color.fromARGB(255, 226, 221, 78),
            backgroundColor: Colors.black12,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          onPressed: rollDice,
          child: const Text('Roll Dice'),
        )
      ],
    );
  }
}
