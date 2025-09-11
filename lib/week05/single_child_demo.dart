import 'package:flutter/material.dart';

class SingleChildDemo extends StatefulWidget {
  const SingleChildDemo({super.key});

  @override
  State<SingleChildDemo> createState() => _SingleChildDemoState();
}

class _SingleChildDemoState extends State<SingleChildDemo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: Text('My app')),
      body: SafeArea(
        child: Container(
          margin:  EdgeInsets.all(16),
          padding:  EdgeInsets.all(16),
          color: Colors.amber, 
          width: 150,
          height: 50,
          alignment: Alignment.center,
          child: Text('Single child'),
        ),
      ),
    );
  }
}
