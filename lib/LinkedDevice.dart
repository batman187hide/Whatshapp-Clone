import 'package:flutter/material.dart';

class LinkedDevicesPage extends StatefulWidget {
  @override
  _LinkedDevicesPageState createState() => _LinkedDevicesPageState();
}

class _LinkedDevicesPageState extends State<LinkedDevicesPage> {
  List<String> linkedDevices = [
    'Device 1 - Last active today at 12:34 PM',
    'Device 2 - Last active yesterday at 4:56 PM',
    'Device 3 - Last active 2 days ago at 9:00 AM',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Linked Devices'),
        backgroundColor: Colors.green,
        actions: [
          IconButton(
            icon: Icon(Icons.add),
            onPressed: () {
              // Handle adding a new device
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: Icon(Icons.link),
            title: Text(
              'Link a new device',
              style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold),
            ),
            onTap: () {
              // Handle linking a new device
            },
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text(
              'Linked Devices',
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: linkedDevices.length,
              itemBuilder: (context, index) {
                final device = linkedDevices[index];
                return ListTile(
                  leading: Icon(Icons.devices),
                  title: Text(device),
                  trailing: IconButton(
                    icon: Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      // Handle unlinking the device
                      setState(() {
                        linkedDevices.removeAt(index);
                      });
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
