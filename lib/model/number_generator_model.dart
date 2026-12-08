import 'dart:math';

import 'package:material_ui/material_ui.dart';

class NumberGeneratorModel extends ChangeNotifier {
  final Random random = Random();

  int number1 = 0;
  int number2 = 0;

  int correct = 0;
  int incorrect = 0;
  int round = 1;

  bool gameOver = false;

  NumberGeneratorModel() {
    generateNumbers();
  }

  // Generate two different random numbers
  void generateNumbers() {
    number1 = random.nextInt(100) + 1;
    number2 = random.nextInt(100) + 1;

    while (number1 == number2) {
      number2 = random.nextInt(100) + 1;
    }

    notifyListeners();
  }

  // Check the selected number
  void checkAnswer(bool selectedFirst) {
    if (gameOver) return;

    if (selectedFirst && number1 > number2) {
      correct++;
    } else if (!selectedFirst && number2 > number1) {
      correct++;
    } else {
      incorrect++;
    }

    // Check if all 10 rounds are completed
    if (round == 10) {
      gameOver = true;
    } else {
      round++;
      generateNumbers();
    }

    notifyListeners();
  }

  // Reset the game
  void resetGame() {
    correct = 0;
    incorrect = 0;
    round = 1;
    gameOver = false;

    generateNumbers();
    notifyListeners();
  }

  // Get the final game result
  String get result {
    if (correct > incorrect) {
      return 'You Won!';
    } else if (incorrect > correct) {
      return 'You Lost!';
    } else {
      return 'It is a Tie!';
    }
  }
}
