import 'package:flutter/material.dart';

class StarredMessagesPage extends StatelessWidget {
  final List<StarredMessage> starredMessages = [
    StarredMessage("Lucky", "Hey! How are you?", "12:00 PM"),
    StarredMessage("Meet", "Let's meet tomorrow.", "10:45 AM"),
    StarredMessage("Megh", "Don't forget the meeting at 5.", "Yesterday"),
    StarredMessage("Kalu", "Happy Birthday!", "2 days ago"),
    // Add more starred messages as needed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Starred Messages'),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: starredMessages.length,
        itemBuilder: (context, index) {
          final message = starredMessages[index];
          return ListTile(
            leading: CircleAvatar(
              child: Text(message.sender[0]), // Display the first letter of the sender's name
            ),
            title: Text(message.sender),
            subtitle: Text(message.text),
            trailing: Text(message.time),
            onTap: () {
              // Handle tap
            },
          );
        },
      ),
    );
  }
}

class StarredMessage {
  final String sender;
  final String text;
  final String time;

  StarredMessage(this.sender, this.text, this.time);
}
