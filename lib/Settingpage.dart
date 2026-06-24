import 'package:flutter/material.dart';
import 'package:whatshapp/LoginPage.dart';

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Settings'),
        backgroundColor: Colors.green,
      ),
      body: ListView(
        children: [
          UserAccountsDrawerHeader(
            accountName: Text("Lucky "),
            accountEmail: Text("7863003584"),
            currentAccountPicture: CircleAvatar(
              backgroundImage: NetworkImage("https://i.pinimg.com/originals/c4/1d/0d/c41d0d81fff1938dde2be20557e7229c.jpg"),
            ),
            decoration: BoxDecoration(color: Colors.green),
          ),
          ListTile(
            leading: Icon(Icons.account_circle, color: Colors.green),
            title: Text('Account'),
            subtitle: Text('Privacy, security, change number'),
            onTap: () {
              // Handle tap
            },
          ),
          ListTile(
            leading: Icon(Icons.chat, color: Colors.green),
            title: Text('Chats'),
            subtitle: Text('Backup, history, wallpaper'),
            onTap: () {
              // Handle tap
            },
          ),
          ListTile(
            leading: Icon(Icons.notifications, color: Colors.green),
            title: Text('Notifications'),
            subtitle: Text('Message, group & call tones'),
            onTap: () {
              // Handle tap
            },
          ),
          ListTile(
            leading: Icon(Icons.data_usage, color: Colors.green),
            title: Text('Storage and Data'),
            subtitle: Text('Network usage, auto-download'),
            onTap: () {
              // Handle tap
            },
          ),
          ListTile(
            leading: Icon(Icons.help_outline, color: Colors.green),
            title: Text('Help'),
            subtitle: Text('Help center, contact us, privacy policy'),
            onTap: () {
              // Handle tap
            },
          ),
          ListTile(
            leading: Icon(Icons.group, color: Colors.green),
            title: Text('Invite a friend'),
            onTap: () {
              // Handle tap
            },
          ),
          Divider(),
          ListTile(
            title: Text('Log Out', style: TextStyle(color: Colors.red)),
            onLongPress:  () {
              Navigator.of(context).pop();
              Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => loginform()),
              );
            },
          ),
        ],
      ),
    );
  }
}
