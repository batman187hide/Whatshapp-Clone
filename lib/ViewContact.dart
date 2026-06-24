import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('lucky College'),
        actions: [
          IconButton(
            icon: Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        children: [
          Container(
            padding: EdgeInsets.all(16.0),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage: NetworkImage(
                      'https://via.placeholder.com/150'), // Replace with actual image URL or asset
                ),
                SizedBox(height: 8),
                Text(
                  'lucky College',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text('~lucky'),
                Text('Education'),
                SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    IconButton(
                      icon: Icon(Icons.call),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: Icon(Icons.payment),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: Icon(Icons.share),
                      onPressed: () {},
                    ),
                  ],
                ),
                SizedBox(height: 16),
                Text('This is a business account.'),
              ],
            ),
          ),
          Divider(),
          ListTile(
            title: Text('Media, links, and docs'),
            subtitle: Text('10'),
            trailing: Icon(Icons.keyboard_arrow_right),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            title: Text('Notifications'),
            onTap: () {},
          ),
          ListTile(
            title: Text('Media visibility'),
            onTap: () {},
          ),
          ListTile(
            title: Text('Encryption'),
            subtitle: Text('Messages and calls are end-to-end encrypted. Tap to verify.'),
            onTap: () {},
          ),
          ListTile(
            title: Text('Disappearing messages'),
            trailing: Switch(value: false, onChanged: (bool value) {}),
            onTap: () {},
          ),
          ListTile(
            title: Text('Chat lock'),
            subtitle: Text('Lock and hide this chat on this device.'),
            trailing: Switch(value: false, onChanged: (bool value) {}),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            title: Text('About and phone number'),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Busy'),
                Text('February 21'),
                Text('+91 78630 03584'),
              ],
            ),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            title: Text('9 Groups in common'),
            onTap: () {},
          ),
          Divider(),
          ListTile(
            title: Text('Add to Favorites'),
            onTap: () {},
          ),
          ListTile(
            title: Text('Block business'),
            onTap: () {},
          ),
          ListTile(
            title: Text('Report business'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
