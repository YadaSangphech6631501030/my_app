import 'package:flutter/material.dart';

class DatepickerDemo extends StatefulWidget {
  const DatepickerDemo({super.key});

  @override
  State<DatepickerDemo> createState() => _DatepickerDemoState();
}

class _DatepickerDemoState extends State<DatepickerDemo> {
  String date = '';
  String time = '';
  String dialog = '';

  // 📅 Date Picker
  void showCalender() async {
    DateTime? dt = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2025, 9, 1),
      lastDate: DateTime(2025, 10, 31),
    );
    if (dt != null) {
      setState(() {
        date = '${dt.day}/${dt.month}/${dt.year}';
      });
    } else {
      setState(() {
        date = 'Please select a date';
      });
    }
  }

  // ⚠️ Alert Dialog
  void showAlert() async {
    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Warning'),
          content: const Text('The item will be removed permanently!'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  dialog = 'You chose OK';
                });
              },
              child: const Text('OK'),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  dialog = 'You cancelled';
                });
              },
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  // ⏰ Time Picker
  void showTime() async {
    TimeOfDay? td = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    setState(() {
      if (td != null) {
        time = '${td.hour}:${td.minute.toString().padLeft(2, '0')}';
      } else {
        time = 'Please select a time';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DatePicker & Dialog Demo')),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            
              Image.network(
                'https://icons.iconarchive.com/icons/hopstarter/button/128/Button-Close-icon.png',
                width: 128,
                height: 128,
              ),
              const SizedBox(height: 20),
              Text(date.isEmpty ? 'No date selected' : 'Selected date: $date'),
              const SizedBox(height: 10),
              FilledButton.icon(
                onPressed: showCalender,
                icon: const Icon(Icons.calendar_today),
                label: const Text('Select Date'),
              ),
              const SizedBox(height: 20),
              Text(time.isEmpty ? 'No time selected' : 'Selected time: $time'),
              const SizedBox(height: 10),
              FilledButton.icon(
                onPressed: showTime,
                icon: const Icon(Icons.access_time),
                label: const Text('Select Time'),
              ),
              const SizedBox(height: 30),
              FilledButton(
                onPressed: showAlert,
                style: FilledButton.styleFrom(backgroundColor: Colors.red),
                child: const Text('Show Alert'),
              ),
              const SizedBox(height: 20),
              Text(
                dialog,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
