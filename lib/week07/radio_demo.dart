import 'package:flutter/material.dart';

class RadioDemo extends StatefulWidget {
  const RadioDemo({super.key});

  @override
  State<RadioDemo> createState() => _RadioDemoState();
}

class _RadioDemoState extends State<RadioDemo> {

  int radio1 = 9;

  void updateRadio1(int? value) {
    setState(() {
      radio1 = value!;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Column(
        children: [
          Row(children: [
            Radio(value: 0, groupValue: radio1, onChanged: updateRadio1),
            Text('0'),
            Radio(value: 1, groupValue: radio1, onChanged: updateRadio1),
            Text('1'),
            SizedBox(height: 10),
            Text('You choose $radio1'),
           ],
           
          ),
        ],
      ),
      ),
    );
  }
}