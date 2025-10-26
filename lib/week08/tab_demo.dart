import 'package:flutter/material.dart';

class TabDemo extends StatefulWidget {
  const TabDemo({super.key});

  @override
  State<TabDemo> createState() => _TabDemoState();
}

class _TabDemoState extends State<TabDemo> {
  String msg1 = '';
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, 
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
           backgroundColor: Color.fromARGB(255, 160, 219, 209),
             title: Text('Request List', style: TextStyle(color: Colors.white), ),
          // bottom: TabBar(tabs: [
          //   Tab(icon: Icon(Icons.home), text: 'Home'),
          //   Tab(icon: Icon(Icons.train), text: 'Train'),
          //   Tab(icon: Icon(Icons.bike_scooter), text: 'Bike')
          // ]
          //     ),
           ),
           bottomNavigationBar: Container(
            color: Color.fromARGB(255, 160, 219, 209),
            child:  TabBar(
              tabs: [
              Tab(icon: Icon(Icons.door_back_door,color: Colors.white,), text: 'Rooms',),
              Tab(icon: Icon(Icons.find_in_page,color: Colors.white,), text: 'Requst'),
              Tab(icon: Icon(Icons.lock_clock_sharp,color: Colors.white,), text: 'History'),
               Tab(icon: Icon(Icons.account_box,color: Colors.white,), text: 'Account')
           ]
              ),
           ),
           body: TabBarView(children: [
          SingleChildScrollView(
  child: Column(
    children: [
      // กรอบ 1
      Container(
      
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Room 101'),
              Text('Date: 1/11/1010'),
              Text('Time: 08:00 - 10:00'),
              Text('Status: Disable')
            ],
          ),
          
        ),
      ),

      Container(
      
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Room 101'),
              Text('Date: 1/11/1010'),
              Text('Time: 08:00 - 10:00'),
              Text('Status: Disable')
            ],
          ),
          
        ),
      ),

       Container(
      
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Room 101'),
              Text('Date: 1/11/1010'),
              Text('Time: 08:00 - 10:00'),
              Text('Status: Disable')
            ],
          ),
          
        ),
      ),
       Container(
      
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Room 101'),
              Text('Date: 1/11/1010'),
              Text('Time: 08:00 - 10:00'),
              Text('Status: Disable')
            ],
          ),
          
        ),
      ),

    Container(
      
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Room 101'),
              Text('Date: 1/11/1010'),
              Text('Time: 08:00 - 10:00'),
              Text('Status: Disable')
            ],
          ),
          
        ),
      ),

       Container(
      
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Room 101'),
              Text('Date: 1/11/1010'),
              Text('Time: 08:00 - 10:00'),
              Text('Status: Disable')
            ],
          ),
          
        ),
      ),

    Container(
      
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        height: 100,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Room 101'),
              Text('Date: 1/11/1010'),
              Text('Time: 08:00 - 10:00'),
              Text('Status: Disable')
            ],
          ),
          
        ),
      ),

    ],
  ),
),






               Container(child: Icon(Icons.access_alarm),),
                Container(color: Colors.orange,
                 child:  
                 Row(
                   children: [
                     FilledButton(onPressed: () {
                      setState(() {
                        msg1 = 'change!!';
                      });
                     }, child: Text('OK')),
                     FilledButton(onPressed: () {}, child: Text('Cancel')),
                   ],
                 )),
              ]
           ),
          ),
        );
  }
}