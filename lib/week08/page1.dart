import 'package:flutter/material.dart';
import 'package:my_app/week08/fruit.dart';
import 'package:my_app/week08/page2.dart';

class Page1 extends StatelessWidget {
  const Page1({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Page 1'),
      ),
      body: Container(
        alignment: Alignment.topCenter,
        padding: const EdgeInsets.all(20),
        child: FilledButton(
          onPressed: () {
            // Jump to Page2 and send data
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => Page2(
                  fruit: Fruit(
                    'apple', 15, ['10 Oct', '19 Oct']
                  ),
                ),
              ),
            );
          },
          child: const Text('Next'),
        ),
      ),
    );
  }
}
