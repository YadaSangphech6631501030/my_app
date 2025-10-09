import 'package:flutter/material.dart';

class SilderDemo extends StatefulWidget {
  const SilderDemo({super.key});

  @override
  State<SilderDemo> createState() => _SilderDemoState();
}

class _SilderDemoState extends State<SilderDemo> {
  @override
  
  double slider1 = 0.5;
  double slider2 = 50;

  void updateSlider1(double? value){
    setState(() {
      slider1 = value!;
    });
  }

  void updateSlider2(double? value){
    setState(() {
      slider2 = value!;
    });
  }

  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Column(
        children: [
          Text('Default Slider, value: $slider1'),
          Slider(value: slider1, divisions: 10, 
          label: slider1.toString(), 
          onChanged: updateSlider1
          ),
          SizedBox(height: 20),
          Text('Customer Slider, value : ${slider2.round()}'),
           Slider(
            min:0,
            max:100,
            value: slider2, 
            divisions: 5, 
          label: slider2.round().toString(), 
         onChanged: updateSlider2
          ),
        ],
      )),
    );
  }
}