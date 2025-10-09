import 'dart:convert';

import 'package:flutter/material.dart';

class DatepickerDemo extends StatefulWidget {
  const DatepickerDemo({super.key});

  @override
  State<DatepickerDemo> createState() => _DatepickerDemoState();
}

class _DatepickerDemoState extends State<DatepickerDemo> {

  String date = '';
  String time = '';

  void showCalender () async{
    DateTime? dt = await  showDatePicker(context: context, 
    initialDate: DateTime.now(),
    firstDate: DateTime(2025, 9 ,1), 
    lastDate: DateTime(2025, 10, 31)
    );
    if(dt != null){
      setState(() {
        date = '${dt.day}/${dt.month}/${dt.year}';
      });
    }
    else{
      setState(() {
        date = 'Please select a date';
      });
    }
  }

  void showTime() async {
    TimeOfDay? td =  await showTimePicker(context: context, initialTime: TimeOfDay.now()
    );
    if(td != null){
      time = '${td.hour}:${td.minute}';
    }else {
      setState(() {
        time = 'Please select a time';
      });
    }
  }
    @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Column(
        children: [
          Text(date),
          FilledButton.icon(onPressed: showTime, icon: Icon(Icons.access_time), label: Text('Selected')),
        ],
      ),
      ),
    );
  }
}