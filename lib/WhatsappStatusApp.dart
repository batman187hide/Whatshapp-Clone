import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:whatshapp/Broadcastpage.dart';
import 'package:whatshapp/Camerpage.dart';
import 'package:whatshapp/Helper/viewProduct.dart';
import 'package:whatshapp/LinkedDevice.dart';
import 'package:whatshapp/Newgrouppage.dart';
import 'package:whatshapp/Paymentpage.dart';
import 'package:whatshapp/Settingpage.dart';
import 'package:whatshapp/Starredmessages.dart';
import 'package:whatshapp/searchpage.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WhatsApp Status',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: StatusScreen(),
    );
  }
}

class StatusScreen extends StatelessWidget {
  final List<Status> statuses = [
    Status('Lucky', 'Today, 12:34 PM', 'https://th.bing.com/th/id/OIP.oiWtsToPyhziKuKvAAal3AHaI6?rs=1&pid=ImgDetMain'),
    Status('MEET', 'Yesterday, 4:56 PM', 'https://via.placeholder.com/150'),
    Status('Megh', 'Yesterday, 8:45 PM', 'https://via.placeholder.com/150'),
    // Add more statuses as needed
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      floatingActionButton: FloatingActionButton.extended(
        onPressed: (){
          Navigator.of(context).push(MaterialPageRoute(builder: (context)=>CameraPage()));
        }, label: Text(""),icon: Icon(Icons.camera,),),

      appBar: AppBar(
        title:Text(
          "Whatshapp",
          style: TextStyle(color: Colors.green, wordSpacing: 100),
        ),
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>CameraPage() ));

            },
            icon: Icon(Icons.camera_alt, color: Colors.grey),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(MaterialPageRoute(builder: (context)=>SearchPage() ));


            },
            icon: Icon(Icons.search, color: Colors.grey),
          ),
          PopupMenuButton<String>(
            color: Colors.white,
            onSelected: (value) {
              // Handle the selected value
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
              return {'New group', 'New Broadcast', 'Linked devices','Starred messages','Payments','Settings'}.map((String choice) {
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
            leading: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.green, width: 3.0),
              ),
              child: CircleAvatar(
                backgroundImage: NetworkImage('https://via.placeholder.com/150'),
              ),
            ),
            title: Text('My Status'),
            subtitle: Text('Tap to add status update'),
            onTap: () {
              // Handle tap
            },
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Recent updates',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          ...statuses.map((status) => StatusItem(status)).toList(),
        ],
      ),
    );
  }
}

class StatusItem extends StatelessWidget {
  final Status status;

  StatusItem(this.status);

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: Colors.green, width: 3.0),
        ),
        child: CircleAvatar(
          backgroundImage: NetworkImage(status.imageUrl),
          backgroundColor: Colors.black,
        ),
      ),
      title: Text(status.name),
      subtitle: Text(status.time),
      onTap: () {
        // Handle tap
      },
    );
  }
}

class Status {
  final String name;
  final String time;
  final String imageUrl;

  Status(this.name, this.time, this.imageUrl);
}
