import 'package:flutter/material.dart';

class ButtonDemo extends StatefulWidget {
  const ButtonDemo({super.key});

  Widget createIconButton() {
    return OverflowBar(
      alignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: const Icon(Icons.volume_up, color: Colors.red),
          onPressed: () {
            debugPrint('icon button');
          },
        ),
        Ink(
          decoration: const ShapeDecoration(
            shape: CircleBorder(),
            color: Colors.blue,
          ),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.android, color: Colors.white),
          ),
        ),
        Ink(
          decoration: const ShapeDecoration(shape: CircleBorder()),
          child: IconButton(
            onPressed: () {},
            icon: const Icon(Icons.android, color: Colors.green),
          ),
        ),
      ],
    );
  }


  Widget createOutlineButton() {
    return OverflowBar(
      children: [
        OutlinedButton(
          onPressed: () {},
          child: const Text('OutlineButton'),
        ),
        const SizedBox(width: 8),
        OutlinedButton(
          onPressed: () {},
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.red,
            backgroundColor: Colors.amber,
          ),
          child: const Text('Outline button'),
        ),
      ],
    );
  }

  Widget createButtons(){
    return OverflowBar(
      children: [
        TextButton(onPressed: () {}, child: Text('Text button')),
        ElevatedButton(onPressed: () {}, child: Text('Elevated button')),
        FilledButton(onPressed: () {}, child: Text('Filled button')),
           FilledButton(
            onPressed: () {},
           style: FilledButton.styleFrom(backgroundColor: Colors.red), 
           child: Text('Filled button'),
           ),
      ],
    );
  }


  @override
  State<ButtonDemo> createState() => _ButtonDemoState();
}

class _ButtonDemoState extends State<ButtonDemo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 16),
            widget.createIconButton(), 
            const Divider(),
            widget.createOutlineButton(), 
            Divider(),
            widget.createButtons()
          ],
        ),
      ),
    );
  }
}
