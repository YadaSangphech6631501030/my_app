import 'dart:async';
import 'package:flutter/material.dart';

class Week06Ass2 extends StatefulWidget {
  const Week06Ass2({super.key});

  @override
  State<Week06Ass2> createState() => _Week06Ass2State();
}

class _Week06Ass2State extends State<Week06Ass2> {
  int remainingMs = 1000;     
  int clicks = 0;              
  bool isGameRunning = false;  
  Timer? timer;

  void startGame() {
    timer?.cancel();
    setState(() {
      remainingMs = 1000;      
      clicks = 0;              
      isGameRunning = true;    
    });

    timer = Timer.periodic(const Duration(milliseconds: 10), (t) {
      setState(() {
        remainingMs -= 10;
        if (remainingMs <= 0) {
          remainingMs = 0;
          isGameRunning = false; 
          t.cancel();
        }
      });
    });
  }

  void clickButton() {
    if (isGameRunning && remainingMs > 0) {
      setState(() {
        clicks += 1;
      });
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double timeInSec = remainingMs / 1000;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              timeInSec.toStringAsFixed(2),
              style: const TextStyle(fontSize: 30, color: Colors.red),
            ),
            Text(
              "Clicks: $clicks",
              style: const TextStyle(fontSize: 30, color: Colors.black),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: clickButton, 
                  icon: const Icon(Icons.touch_app, size: 24, color: Colors.white),
                  label: const Text(
                    "CLICK",
                    style: TextStyle(fontSize: 20, color: Colors.white),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.lightGreen, 
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                ),

                ElevatedButton(
                  onPressed: startGame,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                    side: const BorderSide(color: Colors.grey),
                    backgroundColor: Colors.white,
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text("PLAY", style: TextStyle(fontSize: 20, color: Colors.red)),
                      SizedBox(width: 8),
                      Icon(Icons.replay, size: 24, color: Colors.black),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
