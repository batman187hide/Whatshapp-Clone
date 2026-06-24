import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: DisappearingMessagesPage(),
    );
  }
}

class DisappearingMessagesPage extends StatefulWidget {
  @override
  _DisappearingMessagesPageState createState() =>
      _DisappearingMessagesPageState();
}

class _DisappearingMessagesPageState extends State<DisappearingMessagesPage> {
  String _selectedTimer = 'Off';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Disappearing messages'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Container(
            alignment: Alignment.center,
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Icon(
                  Icons.timer,
                  size: 100,
                  color: Colors.green,
                ),
                SizedBox(height: 16),
                Text(
                  'Make messages in this chat disappear',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'For more privacy and storage, new messages will disappear from this chat for everyone after the selected duration except when kept. Anyone in the chat can change this setting.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14),
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Text(
            'Message timer',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          RadioListTile<String>(
            title: Text('24 hours'),
            value: '24 hours',
            groupValue: _selectedTimer,
            onChanged: (value) {
              setState(() {
                _selectedTimer = value!;
              });
            },
          ),
          RadioListTile<String>(
            title: Text('7 days'),
            value: '7 days',
            groupValue: _selectedTimer,
            onChanged: (value) {
              setState(() {
                _selectedTimer = value!;
              });
            },
          ),
          RadioListTile<String>(
            title: Text('90 days'),
            value: '90 days',
            groupValue: _selectedTimer,
            onChanged: (value) {
              setState(() {
                _selectedTimer = value!;
              });
            },
          ),
          RadioListTile<String>(
            title: Text('Off'),
            value: 'Off',
            groupValue: _selectedTimer,
            onChanged: (value) {
              setState(() {
                _selectedTimer = value!;
              });
            },
          ),
          SizedBox(height: 24),
          ListTile(
            leading: Icon(Icons.timer),
            title: Text('Try a default message timer'),
            subtitle: Text('Start your new chats with disappearing messages'),
            onTap: () {
              // Handle default message timer action
            },
          ),
        ],
      ),
    );
  }
}
