import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Meet Collage'),
      ),
      body: MediaList(),
    );
  }
}

class MediaList extends StatelessWidget {
  final List<Map<String, dynamic>> mediaData = [
    {'month': 'May', 'image': 'assets/may.jpg'},
    {'month': 'April', 'image': 'assets/april.jpg'},
    {'month': 'March', 'image': 'assets/march.jpg'},
    {'month': 'January', 'image': 'assets/january.jpg'},
    {'month': '2023', 'image': 'assets/2023.jpg'},
    {'month': '2022', 'image': 'assets/2022.jpg'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: mediaData.length,
      itemBuilder: (context, index) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                mediaData[index]['month'],
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
            Container(
              height: 100,
              child: Image.asset(mediaData[index]['image']),
            ),
          ],
        );
      },
    );
  }
}
