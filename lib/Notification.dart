import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('WhatsApp Mute Notifications'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return MuteNotificationsDialog();
              },
            );
          },
          child: Text('Mute Notifications'),
        ),
      ),
    );
  }
}

class MuteNotificationsDialog extends StatefulWidget {
  @override
  _MuteNotificationsDialogState createState() =>
      _MuteNotificationsDialogState();
}

class _MuteNotificationsDialogState extends State<MuteNotificationsDialog> {
  String _selectedDuration = '8 hours';

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Mute notifications'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Other members will not see that you muted this chat. You will still be notified if you are mentioned.',
          ),
          SizedBox(height: 16),
          RadioListTile<String>(
            title: Text('8 hours'),
            value: '8 hours',
            groupValue: _selectedDuration,
            onChanged: (value) {
              setState(() {
                _selectedDuration = value!;
              });
            },
          ),
          RadioListTile<String>(
            title: Text('1 week'),
            value: '1 week',
            groupValue: _selectedDuration,
            onChanged: (value) {
              setState(() {
                _selectedDuration = value!;
              });
            },
          ),
          RadioListTile<String>(
            title: Text('Always'),
            value: 'Always',
            groupValue: _selectedDuration,
            onChanged: (value) {
              setState(() {
                _selectedDuration = value!;
              });
            },
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            // Handle OK action here
            Navigator.of(context).pop();
          },
          child: Text('OK'),
        ),
      ],
    );
  }
}
