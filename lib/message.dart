import 'package:flutter/material.dart';
import 'package:whatshapp/Camerpage.dart';
import 'package:whatshapp/Groupinfopage.dart';
import 'package:whatshapp/Media.dart';
import 'package:whatshapp/WhatsAppCallScreen.dart';
import 'package:whatshapp/searchpage.dart';

class Message extends StatefulWidget {
  const Message({super.key});

  @override
  State<Message> createState() => _MessageState();
}

class _MessageState extends State<Message> {
  void _onMenuItemSelected(String value) {
    switch (value) {
      case 'Group info':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => GroupInfoPage()), // Ensure NewGroupPage is created
        );
        break;
      case 'Group media':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => HomePage()), // Ensure NewGroupPage is created
        );
        break;
      case 'Search':
        Navigator.of(context).push(
          MaterialPageRoute(builder: (context) => SearchPage()),
        );
        break;
      case 'Mute notifications':
      // Mute notifications logic
        break;
      case 'Disappearing messages':
      // Disappearing messages logic
        break;
      case 'Wallpaper':
      // Change wallpaper logic
        break;
      case 'More':
      // Handle 'More' option
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "TapiDiplomaCollage2022",
          style: TextStyle(color: Colors.green, wordSpacing: 100),
        ),
        backgroundColor: Colors.white,
        actions: [
          PopupMenuButton<String>(
            color: Colors.white,
            onSelected: _onMenuItemSelected,
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                value: 'Group info',
                child: Text('Group info'),
              ),
              PopupMenuItem<String>(
                value: 'Group media',
                child: Text('Group media'),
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
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Card(
                        color: Colors.blueAccent,
                        elevation: 30,
                        child: Align(
                          alignment: Alignment.center,
                          child: Text("Good Morning"),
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
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Card(
                            color: Colors.green,
                            elevation: 30,
                            child: Align(
                              alignment: Alignment.center,
                              child: Text("Very Good Morning"),
                            ),
                          ),
                        ),
                      ],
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
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Card(
                            color: Colors.blueAccent,
                            elevation: 30,
                            child: Align(
                              alignment: Alignment.center,
                              child: Text("What is your Today's plan ?"),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Align(
                          alignment: Alignment.topRight,
                        ),
                        Container(
                          height: 50,
                          width: 150,
                          margin: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.lightBlue,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Card(
                            color: Colors.green,
                            elevation: 30,
                            child: Align(
                              alignment: Alignment.center,
                              child: Text(
                                  "Nothing just going to Gym for Workout after on work"),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        Container(
                          height: 50,
                          width: 200,
                          margin: EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: Colors.lightBlue,
                            borderRadius: BorderRadius.circular(20),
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
                      ],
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
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Card(
                            color: Colors.green,
                            elevation: 30,
                            child: Align(
                              alignment: Alignment.center,
                              child: Text("What about you ?"),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Container(
                      height: 50,
                      width: 100,
                      margin: EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.lightBlue,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Card(
                        color: Colors.blueAccent,
                        elevation: 30,
                        child: Align(
                          alignment: Alignment.center,
                          child: Text(
                              "i am going out of city for weeding with famile"),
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
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Card(
                            color: Colors.green,
                            elevation: 30,
                            child: Align(
                              alignment: Alignment.center,
                              child: Text(
                                  "Ohk dude enojy the day Take care❤️"),
                            ),
                          ),
                        ),
                      ],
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
                    FloatingActionButton(
                      onPressed: () {},
                      child: Icon(Icons.send),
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
