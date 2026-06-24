import 'package:flutter/material.dart';
import 'package:whatshapp/Blockpage.dart';
import 'package:whatshapp/Camerpage.dart';
import 'package:whatshapp/Disapparingmessage.dart';
import 'package:whatshapp/Media.dart';
import 'package:whatshapp/Notification.dart';
import 'package:whatshapp/Reportpage.dart';
import 'package:whatshapp/ViewContact.dart';
import 'package:whatshapp/WhatsAppCallScreen.dart';
import 'package:whatshapp/chartwallpaperpage.dart';
import 'package:whatshapp/searchpagechart.dart';

class messageTest1 extends StatefulWidget {
  const messageTest1({super.key});

  @override
  State<messageTest1> createState() => _messageTestState1();
}

class _messageTestState1 extends State<messageTest1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Jenil:-'),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => CameraPage()),
              );
            },
            icon: Icon(Icons.videocam, color: Colors.grey),
          ),
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => WhatsAppCallScreen()),
              );
            },
            icon: Icon(Icons.call, color: Colors.grey),
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              // Handle menu actions based on the selected value
              switch (value) {
                case 'View contact':
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => ProfilePage()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
                  );

                  break;
                case 'Report':
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => ReportPage()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
                  );
                  break;
                case 'Block':
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => BlockPage()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
                  );
                  break;
                case 'Search':
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => SearchPage()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
                  );
                  break;
                case 'Mute notifications':
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => MuteNotificationsDialog()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
                  );
                  break;
                case 'Disappearing messages':
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => DisappearingMessagesPage()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
                  );
                  break;
                case 'Wallpaper':
                  Navigator.of(context).push(
                    MaterialPageRoute(builder: (context) => ChatWallpaperPage()), // Ensure NewGroupPage is created// Ensure NewGroupPage is created
                  );
                  break;
                default:
                  print('Unknown action');
              }
            },
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                value: 'View contact',
                child: Text('View contact'),
              ),
              PopupMenuItem<String>(
                value: 'Report',
                child: Text('Report'),
              ),
              PopupMenuItem<String>(
                value: 'Block',
                child: Text('Block'),
              ),
              PopupMenuItem<String>(
                value: 'Search',
                child: Text('Search'),
              ),
              PopupMenuItem<String>(
                value: 'Mute notifications',
                child: Text('Mute notifications'),
              ),
              PopupMenuItem<String>(
                value: 'Disappearing messages',
                child: Text('Disappearing messages'),
              ),
              PopupMenuItem<String>(
                value: 'Wallpaper',
                child: Text('Wallpaper'),
              ),
              PopupMenuItem<String>(
                value: 'More',
                child: Text('More'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: Container(
              width: MediaQuery.of(context).size.width,
              height: MediaQuery.of(context).size.height,

              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage('IMG/p.jpg'), // Add your image in the assets folder and update the path
                  fit: BoxFit.cover,
                ),
              ),

              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Align(
                      alignment: Alignment.topLeft,
                    ),
                    Container(
                      height: 50,
                      width: 100,
                      margin: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                          color: Colors.lightBlue,
                          borderRadius: BorderRadius.circular(20)
                      ),
                      child: Card(
                        color: Colors.blueAccent,
                        elevation: 30,
                        child: Align(
                          alignment: Alignment.center,
                          child: Text("Hiii"),
                        ),
                      ),
                    ),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                          ),
                          Container(
                            height: 50,
                            width: 100,
                            margin: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                color: Colors.lightBlue,
                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Card(
                              color: Colors.green,
                              elevation: 30,
                              child: Align(
                                alignment: Alignment.center,
                                child: Text("hiii"),
                              ),
                            ),
                          ),
                        ]
                    ),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [

                          Container(
                            height: 50,
                            width: 200,
                            margin: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                color: Colors.lightBlue,
                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Card(
                              color: Colors.blueAccent,
                              elevation: 30,
                              child: Align(
                                alignment: Alignment.center,
                                child: Text("Let's Play Game?"),
                              ),
                            ),
                          ),
                        ]
                    ),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                          ),
                          Container(
                            height: 150,
                            width: 150,
                            margin: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                color: Colors.lightBlue,
                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Card(
                              color: Colors.green,
                              elevation: 30,
                              child: Align(
                                alignment: Alignment.center,
                                child: Text("I'm in! 7PM Work's for me."),
                              ),
                            ),
                          ),
                        ]
                    ),
                    Column(
                        children: [

                          Container(
                            height: 50,
                            width: 200,
                            margin: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                color: Colors.lightBlue,
                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Card(
                              color: Colors.blueAccent,
                              elevation: 30,
                              child: Align(
                                alignment: Alignment.center,
                                child: Text("ohk dude"),
                              ),
                            ),
                          ),
                        ]
                    ),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                          ),
                          Container(
                            height: 150,
                            width: 100,
                            margin: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                color: Colors.lightBlue,
                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Card(
                              color: Colors.green,
                              elevation: 30,
                              child: Align(
                                alignment: Alignment.center,
                                child: Text("Perfect.What game should we Play?"),
                              ),
                            ),
                          ),
                        ]
                    ),
                    Container(
                      height: 150,
                      width: 100,
                      margin: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                          color: Colors.lightBlue,
                          borderRadius: BorderRadius.circular(20)
                      ),
                      child: Card(
                        color: Colors.blueAccent,
                        elevation: 30,
                        child: Align(
                          alignment: Alignment.center,
                          child: Text("How about BattleGround Mobile India?"),
                        ),
                      ),
                    ),
                    Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Align(
                            alignment: Alignment.topRight,
                          ),
                          Container(
                            height: 150,
                            width: 100,
                            margin: EdgeInsets.all(20),
                            decoration: BoxDecoration(
                                color: Colors.lightBlue,
                                borderRadius: BorderRadius.circular(20)
                            ),
                            child: Card(
                              color: Colors.green,
                              elevation: 30,
                              child: Align(
                                alignment: Alignment.center,
                                child: Text("I love BattleGround!I'm in for that."),
                              ),
                            ),
                          ),
                        ]
                    ),

                  ],
                ),
              ),
            ),
          ),


          Container(
            width: MediaQuery.of(context).size.width,
            height: 50,
            color: Colors.green,
            child: Row(
              children: [
                Icon(Icons.person),
                Text("Lucky:"),
                Flexible(
                  child: TextFormField(
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      border: OutlineInputBorder(),

                      hintText: 'Enter a Text',
                      hintStyle: TextStyle(color: Colors.white),
                      fillColor: Colors.white,
                      filled: true,

                    ),
                  ),
                ),
                Row(
                  children: [
                    FloatingActionButton(onPressed: (){

                    },

                      child:
                      Icon(Icons.send),

                    )
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
