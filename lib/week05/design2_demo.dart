import 'package:flutter/material.dart';

class Design2Demo extends StatefulWidget {
  const Design2Demo({super.key});

  @override
  State<Design2Demo> createState() => _Design2DemoState();
}

class _Design2DemoState extends State<Design2Demo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('My Profile', style: TextStyle(color: Colors.white),), 
        backgroundColor: Colors.black, 
        centerTitle: true
        ),
        backgroundColor: Colors.grey[800],
        body: 
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //<img src="https://icons.iconarchive.com/icons/iconcreme/halloween/128/Cat-icon.png" width="128" height="128">
              Center(
                child: CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.blue,
                  backgroundImage: NetworkImage
                  ('https://icons.iconarchive.com/icons/iconcreme/halloween/128/Cat-icon.png'
                  ),
                          ),
              ),
            Divider(color: Colors.grey, height: 60),
            Text('Name', style: TextStyle(color: Colors.grey[400])),
            Text('John Doe', style: TextStyle(color: Colors.yellow[400], fontSize: 22)
            ),
             Text('Age', style: TextStyle(color: Colors.grey[400])),
            Text('22', style: TextStyle(color: Colors.yellow[400], fontSize: 22)
            ),
           Row(children: [
            Icon(Icons.email, color: Colors.grey),
            Text('John_Doe@test.com', style: TextStyle(color: Colors.grey[400]
            ),
            ),
           ],
           )
            ],
          ),
        ),
    );
  }
}