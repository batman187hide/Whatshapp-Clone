import 'package:flutter/material.dart';
import 'package:whatshapp/Broadcastpage.dart';
import 'package:whatshapp/Camerpage.dart';
import 'package:whatshapp/LinkedDevice.dart';
import 'package:whatshapp/Megh.dart';
import 'package:whatshapp/MessageTest1.dart';
import 'package:whatshapp/Newgrouppage.dart';
import 'package:whatshapp/Paymentpage.dart';
import 'package:whatshapp/Settingpage.dart';
import 'package:whatshapp/Starredmessages.dart';
// Ensure correct file path
import 'package:whatshapp/message.dart';
import 'package:whatshapp/messageTest.dart';
import 'package:whatshapp/searchpage.dart'; // Ensure correct file path

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  void _onMenuItemSelected(String value) {
    switch (value) {
      case 'New group':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => NewGroupPage()), // Ensure NewGroupPage is created
        );
        break;
      case 'New Broadcast':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => NewBroadcastPage()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
        );
      // Handle New Broadcast
        break;
      case 'Linked devices':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => LinkedDevicesPage()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
        );
      // Handle Linked devices
        break;
      case 'Starred messages':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => StarredMessagesPage()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
        );
      // Handle Starred messages
        break;
      case 'Payments':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => PaymentsPage()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
        );
      // Handle Payments
        break;
      case 'Product':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => PaymentsPage()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
        );
        // Handle Payments
        break;
      case 'Settings':
        Navigator.of(context).pop();
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => SettingsPage()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
        );
      case 'Product':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => PaymentsPage()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
        );

        break;

    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Whatshapp",
          style: TextStyle(color: Colors.green, wordSpacing: 100),
        ),
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => CameraPage()),
              );
            },
            icon: Icon(Icons.camera_alt, color: Colors.grey),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => SearchPage()),
              );
            },
            icon: Icon(Icons.search, color: Colors.grey),
          ),
          PopupMenuButton<String>(
            color: Colors.white,
            onSelected: _onMenuItemSelected,
            itemBuilder: (BuildContext context) {
              return {
                'New group',
                'New Broadcast',
                'Linked devices',
                'Starred messages',
                'Payments',
                'Settings'
              }.map((String choice) {
                return PopupMenuItem<String>(
                  value: choice,
                  child: Text(
                    choice,
                    style: TextStyle(color: Colors.black), // Text color
                  ),
                );
              }).toList();
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          ListTile(
            leading: CircleAvatar(child: Text("L")),
            title: Text("Group Chat"),
            trailing: Icon(Icons.next_plan),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => Message()), // Ensure MessagePage is created
              );
            },
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                  "https://th.bing.com/th/id/OIP.XGQEfPyxjErCtNLXGF45cAHaEK?rs=1&pid=ImgDetMain"),
            ),
            title: Text("Meet"),
            trailing: Icon(Icons.next_plan),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => messageTest()), // Ensure MessagePage is created
              );
              // Handle tap
            },
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                  "https://th.bing.com/th/id/OIP.OZDwXkIvn7N-YOmWqJq6qAHaKq?rs=1&pid=ImgDetMain"),
            ),
            title: Text("Jenil"),
            trailing: Icon(Icons.next_plan),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => messageTest1()), // Ensure MessagePage is created
              );
              // Handle tap
            },
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: NetworkImage(
                  "https://th.bing.com/th/id/OIP.4UUnHI6V0Gg8ZyqnSDUZ3QHaFQ?rs=1&pid=ImgDetMain"),
            ),
            title: Text("Megh"),
            trailing: Icon(Icons.next_plan),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => Megh()), // Ensure MessagePage is created
              );
              // Handle tap
            },
          )
        ],
      ),
    );
  }
}
