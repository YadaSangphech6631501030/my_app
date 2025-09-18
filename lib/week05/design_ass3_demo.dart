import 'dart:math';
import 'package:flutter/material.dart';

class DesignAss3Demo extends StatefulWidget {
  const DesignAss3Demo({super.key});

  @override
  State<DesignAss3Demo> createState() => _DesignAss3DemoState();
}

class _DesignAss3DemoState extends State<DesignAss3Demo> {
  final TextEditingController guessController = TextEditingController();
  int answer = 0;
  int chances = 3;
  String message = '';
  bool gameOver = false; 

  @override
  void initState() {
    super.initState();
    _generateNewNumber();
  }

  void _generateNewNumber() {
    answer = Random().nextInt(10); // 0-9
    chances = 3;
    message = '';
    gameOver = false; // reset game
    guessController.clear();
    setState(() {});
  }

  void _checkGuess() {
    if (guessController.text.isEmpty) {
      setState(() {
        message = 'Please enter a number';
      });
      return;
    }

    int? guess = int.tryParse(guessController.text);
    if (guess == null || guess < 0 || guess > 9) {
      setState(() {
        message = 'Enter a number between 0 and 9';
      });
      return;
    }

    setState(() {
      chances -= 1;

      if (guess == answer) {
        message = 'Correct! The number is $answer';
        gameOver = true; 
      } else if (chances == 0) {
        message = 'Sorry, you lose. The answer is $answer';
        gameOver = true; // แพ้ → จบเกม
      } else if (guess > answer) {
        message = '$guess is too large! $chances Chance(s) left';
      } else {
        message = '$guess is too small! $chances Chance(s) left';
      }
    });

    guessController.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const Text(
              'Guess a number game',
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: guessController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Guess a number 0 - 9',
              ),
              enabled: !gameOver, // ปิดการกรอกเมื่อเกมจบ
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  child: ElevatedButton(
                    onPressed: gameOver ? _generateNewNumber : _checkGuess,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.transparent,
                      shadowColor: Colors.transparent,
                      side: const BorderSide(color: Colors.purple),
                    ),
                    child: Text(
                      gameOver ? 'Replace' : 'Guess',
                      style: const TextStyle(color: Colors.purple),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              message,
              style: const TextStyle(fontSize: 18, color: Colors.red),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
