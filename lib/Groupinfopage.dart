import 'package:flutter/material.dart';

class GroupInfoPage extends StatelessWidget {
  const GroupInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Lucky", style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.teal[700],
        actions: [
          IconButton(
            icon: Icon(Icons.search, color: Colors.white),
            onPressed: () {
              // Implement search functionality here
            },
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              // Handle menu actions
            },
            itemBuilder: (BuildContext context) => [
              PopupMenuItem(
                value: 'Add group description',
                child: Text('Add group description'),
              ),
              PopupMenuItem(
                value: 'Group settings',
                child: Text('Group settings'),
              ),
            ],
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 40,
                backgroundImage: AssetImage('assets/group_avatar.png'),
              ),
              SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Lucky",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Text("Group - 1 member"),
                ],
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  Icon(Icons.call, color: Colors.green),
                  Text("Audio"),
                ],
              ),
              Column(
                children: [
                  Icon(Icons.videocam, color: Colors.green),
                  Text("Video"),
                ],
              ),
              Column(
                children: [
                  Icon(Icons.group_add, color: Colors.green),
                  Text("Add"),
                ],
              ),
              Column(
                children: [
                  Icon(Icons.search, color: Colors.green),
                  Text("Search"),
                ],
              ),
            ],
          ),
          SizedBox(height: 20),
          ListTile(
            title: Text("Add group description"),
            subtitle: Text("Created by You, 1/29/23"),
          ),
          SizedBox(height: 20),
          Text("Media, links, and docs", style: TextStyle(fontWeight: FontWeight.bold)),
          SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Container(
                  color: Colors.grey[300],
                  height: 100,
                  child: Image.asset('assets/sample_media_1.png'), // Placeholder image
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Container(
                  color: Colors.grey[300],
                  height: 100,
                  child: Image.asset('assets/sample_media_2.png'), // Placeholder image
                ),
              ),
              SizedBox(width: 10),
              Expanded(
                child: Container(
                  color: Colors.grey[300],
                  height: 100,
                  child: Image.asset('assets/sample_media_3.png'), // Placeholder image
                ),
              ),
            ],
          ),
          SizedBox(height: 20),
          ListTile(
            leading: Icon(Icons.notifications, color: Colors.teal[700]),
            title: Text("Notifications"),
            onTap: () {
              // Handle notifications setting
            },
          ),
          ListTile(
            leading: Icon(Icons.visibility, color: Colors.teal[700]),
            title: Text("Media visibility"),
            onTap: () {
              // Handle media visibility setting
            },
          ),
          ListTile(
            leading: Icon(Icons.star, color: Colors.teal[700]),
            title: Text("Starred messages"),
            subtitle: Text("7"),
            onTap: () {
              // Handle starred messages
            },
          ),
          ListTile(
            leading: Icon(Icons.lock, color: Colors.teal[700]),
            title: Text("Encryption"),
            subtitle: Text("Messages and calls are end-to-end encrypted. Tap to learn more."),
            onTap: () {
              // Handle encryption info
            },
          ),
          ListTile(
            leading: Icon(Icons.timer_off, color: Colors.teal[700]),
            title: Text("Disappearing messages"),
            subtitle: Text("Off"),
            onTap: () {
              // Handle disappearing messages setting
            },
          ),
          ListTile(
            leading: Icon(Icons.lock_outline, color: Colors.teal[700]),
            title: Text("Chat lock"),
            subtitle: Text("Lock and hide this chat on this device."),
            onTap: () {
              // Handle chat lock
            },
          ),
          ListTile(
            leading: Icon(Icons.settings, color: Colors.teal[700]),
            title: Text("Group permissions"),
            onTap: () {
              // Handle group permissions
            },
          ),
          ListTile(
            leading: Icon(Icons.group, color: Colors.teal[700]),
            title: Text("Add group to a community"),
            subtitle: Text("Bring members together in topic-based groups"),
            onTap: () {
              // Handle adding group to a community
            },
          ),
          ListTile(
            title: Text("1 member", style: TextStyle(fontWeight: FontWeight.bold)),
          ),
          ListTile(
            leading: Icon(Icons.person_add, color: Colors.teal[700]),
            title: Text("Add members"),
            onTap: () {
              // Handle adding members
            },
          ),
          ListTile(
            leading: Icon(Icons.link, color: Colors.teal[700]),
            title: Text("Invite via link"),
            onTap: () {
              // Handle inviting via link
            },
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundImage: AssetImage('assets/your_avatar.png'),
            ),
            title: Text("You"),
            subtitle: Text("Don't argue with legends 😎"),
            trailing: Text("Group Admin", style: TextStyle(color: Colors.green)),
          ),
          ListTile(
            leading: Icon(Icons.favorite, color: Colors.teal[700]),
            title: Text("Add to Favorites"),
            onTap: () {
              // Handle adding to favorites
            },
          ),
          ListTile(
            leading: Icon(Icons.exit_to_app, color: Colors.red),
            title: Text("Exit group"),
            onTap: () {
              // Handle exiting the group
            },
          ),
          ListTile(
            leading: Icon(Icons.report, color: Colors.red),
            title: Text("Report group"),
            onTap: () {
              // Handle reporting the group
            },
          ),
        ],
      ),
    );
  }
}
