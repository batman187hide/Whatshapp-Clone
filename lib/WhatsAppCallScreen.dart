import 'package:flutter/material.dart';

class WhatsAppCallScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF075E54),
        title: Row(
          children: [
            Text(''),
            Spacer(),
            Icon(Icons.more_vert),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.emoji_people, size: 30),
                      SizedBox(width: 8),
                      Icon(Icons.emoji_people, size: 30),
                    ],
                  ),
                  SizedBox(height: 16),
                  Text(
                    '1.06.01',
                    style: TextStyle(fontSize: 24, color: Colors.white70),
                  ),
                  SizedBox(height: 16),
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: Colors.grey,
                    child: Icon(Icons.person, size: 80, color: Colors.white),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 32.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton(
                  heroTag: 'mute',
                  onPressed: () {},
                  child: Icon(Icons.mic_off),
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                ),
                FloatingActionButton(
                  heroTag: 'end_call',
                  onPressed: () {},
                  child: Icon(Icons.call_end),
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                FloatingActionButton(
                  heroTag: 'speaker',
                  onPressed: () {},
                  child: Icon(Icons.volume_up),
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.black,
                ),
              ],
            ),
          ),
        ],
      ),
      backgroundColor: Colors.grey[850],
    );
  }
}

void main() {
  runApp(MaterialApp(
    home: WhatsAppCallScreen(),
  ));
}
