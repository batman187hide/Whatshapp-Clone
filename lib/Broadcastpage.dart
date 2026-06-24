import 'package:flutter/material.dart';

class NewBroadcastPage extends StatefulWidget {
  @override
  _NewBroadcastPageState createState() => _NewBroadcastPageState();
}

class _NewBroadcastPageState extends State<NewBroadcastPage> {
  List<String> contacts = [
    'Alice',
    'Bob',
    'Charlie',
    'David',
    'Eve',
    'Frank',
    'Grace',
    'Heidi',
    'Ivan',
    'Judy'
  ];

  List<String> selectedContacts = [];

  void _toggleSelection(String contact) {
    setState(() {
      if (selectedContacts.contains(contact)) {
        selectedContacts.remove(contact);
      } else {
        selectedContacts.add(contact);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('New Broadcast'),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: Icon(Icons.check),
            onPressed: () {
              // Handle broadcast creation
              print('Selected Contacts: $selectedContacts');
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          final isSelected = selectedContacts.contains(contact);
          return ListTile(
            leading: CircleAvatar(
              child: Text(contact[0]),
            ),
            title: Text(contact),
            trailing: isSelected
                ? Icon(Icons.check_circle, color: Colors.green)
                : Icon(Icons.check_circle_outline),
            onTap: () => _toggleSelection(contact),
          );
        },
      ),
    );
  }
}
