import 'package:flutter/material.dart';
import 'package:whatshapp/Broadcastpage.dart';
import 'package:whatshapp/Camerpage.dart';
import 'package:whatshapp/Helper/viewProduct.dart';
import 'package:whatshapp/LinkedDevice.dart';
import 'package:whatshapp/Newgrouppage.dart';
import 'package:whatshapp/Paymentpage.dart';
import 'package:whatshapp/Rowcol.dart';
import 'package:whatshapp/Settingpage.dart';
import 'package:whatshapp/Starredmessages.dart';
import 'package:whatshapp/WhatsAppCallScreen.dart';
import 'package:whatshapp/searchpage.dart';

class ListOfCall extends StatefulWidget {
  const ListOfCall({super.key});

  @override
  State<ListOfCall> createState() => _ListOfCallState();
}

class _ListOfCallState extends State<ListOfCall> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(MaterialPageRoute(builder: (context) => dialPad()));
        },
        label: Text(""),
        icon: Icon(Icons.dialpad),
      ),
      appBar: AppBar(
        title: Text(
          "Whatshapp",
          style: TextStyle(color: Colors.green, wordSpacing: 100),
        ),
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => CameraPage()));
            },
            icon: Icon(Icons.camera_alt, color: Colors.grey),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context) => SearchPage()));
            },
            icon: Icon(Icons.search, color: Colors.grey),
          ),
          PopupMenuButton<String>(
            color: Colors.white,
            onSelected: (value) {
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
                    MaterialPageRoute(builder: (context) => Viewproduct()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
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
            },
            itemBuilder: (BuildContext context) {
              return {'New group', 'New Broadcast', 'Linked devices', 'Starred messages', 'Payments', 'Settings'}
                  .map((String choice) {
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
            leading: CircleAvatar(child: Icon(Icons.attach_file_rounded)),
            title: Text("Create Call Link"),
            trailing: Icon(Icons.next_plan),
          ),
          Container(
            width: 30,
            height: 30,
            child: Text(
              "Recent",
              style: TextStyle(color: Colors.black, fontSize: 20),
            ),
          ),
          ListTile(
            leading: CircleAvatar(
              child: Image.network(
                  "https://th.bing.com/th/id/OIP.XGQEfPyxjErCtNLXGF45cAHaEK?rs=1&pid=ImgDetMain"),
            ),
            title: Text("Meet"),
            subtitle: Text("1 Minutes ago"),
            trailing: Icon(Icons.call),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => WhatsAppCallScreen()),
              );
            },
          ),
          ListTile(
            leading: CircleAvatar(child: Icon(Icons.circle_rounded)),
            title: Text("Meet"),
            subtitle: Text("9 Minutes ago"),
            trailing: Icon(Icons.call),
            onTap: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => WhatsAppCallScreen()),
              );
            },
          )
        ],
      ),
    );
  }
}
