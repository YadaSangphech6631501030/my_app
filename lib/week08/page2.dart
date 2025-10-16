import 'package:flutter/material.dart';

class Page2 extends StatelessWidget {
  Fruit fruit;

  String name = '';
  int price = 0;
  List date = [];
 
  Page2({
    super.key,
   required this.fruit
  });

  @override
  Widget build(BuildContext context) {
    // Map<String, dynamic> data = ModalRoute.of(context)!.settings.arguments as     Map<String, dynamic>;

    return Scaffold(
      appBar: AppBar(
        title: Text('Pages 2'),
      ),
      body: Column(
        children: [
          // Text('Name : ${data['name']}'),
          // Text('Price : ${data['price']}'),
          // Text('Manufacturing date : ${data['date'][0]}'),
          // Text('Expire : ${data['date'][1]}'),
          Text('Name : ${fruit.name}'),
          Text('Price : ${fruit.price}'),
          Text('Manufacturing date : ${fruit.date}'),
          Text('Expire : $date[1]'),
          FilledButton(onPressed: () {
            //return
            Navigator.pop(context);
          }, child: Text('Back')),
        ],
      ),
    );
  }
}