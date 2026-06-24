import 'package:flutter/material.dart';

class SearchPage extends StatefulWidget {
  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<String> contacts = [
    'Meet',
    'Megh',
    'Jenil',

  ];

  List<String> filteredContacts = [];

  @override
  void initState() {
    super.initState();
    filteredContacts = contacts;
  }

  void _filterContacts(String query) {
    final filtered = contacts.where((contact) {
      final contactLower = contact.toLowerCase();
      final queryLower = query.toLowerCase();

      return contactLower.contains(queryLower);
    }).toList();

    setState(() {
      filteredContacts = filtered;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          decoration: InputDecoration(
            hintText: 'Search...',
            border: InputBorder.none,
            hintStyle: TextStyle(color: Colors.white70),
          ),
          style: TextStyle(color: Colors.white, fontSize: 18.0),
          onChanged: _filterContacts,
        ),
        backgroundColor: Colors.green,
      ),
      body: ListView.builder(
        itemCount: filteredContacts.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: CircleAvatar(
              child: Text(filteredContacts[index][0]),
            ),
            title: Text(filteredContacts[index]),
            onTap: () {
              // Handle contact tap
            },
          );
        },
      ),
    );
  }
}
