import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: ChatWallpaperPage(),
    );
  }
}

class ChatWallpaperPage extends StatefulWidget {
  @override
  _ChatWallpaperPageState createState() => _ChatWallpaperPageState();
}

class _ChatWallpaperPageState extends State<ChatWallpaperPage> {
  double _dimmingValue = 0.5;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Chat Wallpaper'),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Container(
            height: 400,
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey),
            ),
            child: Stack(
              children: [
                // Placeholder for the chat wallpaper preview
                Positioned.fill(
                  child: Container(
                    color: Colors.black,
                    child: Image.asset(
                      'assets/chat_wallpaper.png', // Replace with your wallpaper image
                      fit: BoxFit.cover,
                      color: Colors.black.withOpacity(_dimmingValue),
                      colorBlendMode: BlendMode.darken,
                    ),
                  ),
                ),
                Positioned(
                  bottom: 16,
                  left: 16,
                  right: 16,
                  child: Row(
                    children: [
                      Icon(Icons.emoji_emotions, color: Colors.white),
                      SizedBox(width: 8),
                      Icon(Icons.attach_file, color: Colors.white),
                      SizedBox(width: 8),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            'Your message here...',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.camera_alt, color: Colors.white),
                      SizedBox(width: 8),
                      Icon(Icons.mic, color: Colors.white),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 16),
          Center(
            child: ElevatedButton(
              onPressed: () {
                // Handle change wallpaper action
              },
              child: Text('Change'),
            ),
          ),
          SizedBox(height: 32),
          Text(
            'Wallpaper Dimming',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Slider(
            value: _dimmingValue,
            onChanged: (newValue) {
              setState(() {
                _dimmingValue = newValue;
              });
            },
            min: 0.0,
            max: 1.0,
            divisions: 10,
            label: '${(_dimmingValue * 100).round()}%',
          ),
        ],
      ),
    );
  }
}
