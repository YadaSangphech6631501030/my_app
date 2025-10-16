import 'package:flutter/material.dart';

class PageviewDemo extends StatelessWidget {
   PageviewDemo({super.key});

  PageController pageController = PageController(
    initialPage: 0,
    viewportFraction: 0.9,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: PageView(
        controller: pageController,
        children: [
          Container(color: Colors.yellow, child: Text('Pages 1'),),
           Container(color: Colors.cyan, child: Text('Pages 2'),),
            Container(color: Colors.orange, child: Text('Pages 3'),),
        ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
      onPressed: () {
        pageController.jumpToPage(1);
      },
      child: Icon(Icons.arrow_forward),),
    );
  }
}