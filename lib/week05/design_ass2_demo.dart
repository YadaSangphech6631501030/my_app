import 'package:flutter/material.dart';

class DesignAss2Demo extends StatefulWidget {
  const DesignAss2Demo({super.key});

  @override
  State<DesignAss2Demo> createState() => _DesignAss2DemoState();
}

class _DesignAss2DemoState extends State<DesignAss2Demo> {
  TextEditingController tcNum1 = TextEditingController();
  TextEditingController tcNum2 = TextEditingController();
  String result = '';

  void calculateSum() {
    String input1 = tcNum1.text.trim();
    String input2 = tcNum2.text.trim();

    if (input1.isEmpty || input2.isEmpty) {
      setState(() {
        result = 'Incorrect input';
      });
      return;
    }

    int? num1 = int.tryParse(input1);
    int? num2 = int.tryParse(input2);

    if (num1 == null || num2 == null) {
      setState(() {
        result = 'Incorrect input';
      });
      return;
    }

    setState(() {
    result = 'Result = ${num1 + num2}';
    });
  }

  void clearAll() {
    tcNum1.clear();
    tcNum2.clear();
    setState(() {
      result = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Summation App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch, // ขยายเต็มแนวนอน
          mainAxisAlignment: MainAxisAlignment.start, // ติดขอบบน
          children: [
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: tcNum1,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'First number',
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  '+',
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    controller: tcNum2,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      labelText: 'Second number',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: calculateSum,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text(
                    'Calculate',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton(
                  onPressed: clearAll,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: const Text(
                    'Clear',
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20), 
    Center(
        child: Text(
        result,
        style: const TextStyle(color: Colors.red),
  ),
),

          ],
        ),
      ),
    );
  }
}
