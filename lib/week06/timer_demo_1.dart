import 'package:flutter/material.dart';
import 'dart:async'; 

class TimerDemo1 extends StatefulWidget {
  const TimerDemo1({super.key});

  @override
  State<TimerDemo1> createState() => _TimerDemo1State();
}

class _TimerDemo1State extends State<TimerDemo1> {
  int count = 5;

  @override
  void initState() {
    super.initState();

    Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        count--;
        if (count == 0) {
          timer.cancel(); 
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Align(
          alignment: Alignment.topCenter,
          child: Text(
            count.toString(),
            style: const TextStyle(fontSize: 30),
          ),
        ),
      ),
    );
  }
}
