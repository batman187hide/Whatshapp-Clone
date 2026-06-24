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
  void _showReportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Report lucky?"),
          content: Text(
            "The last 5 messages from this business will be forwarded to WhatsApp. This business will not be notified.",
          ),
          actions: <Widget>[
            Row(
              children: <Widget>[
                Checkbox(value: true, onChanged: (bool? value) {}),
                Text("Block business and delete chat"),
              ],
            ),
            TextButton(
              child: Text("Cancel"),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text("Report"),
              onPressed: () {
                // Add report functionality here
                Navigator.of(context).pop();
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Flutter Popup Example'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => _showReportDialog(context),
          child: Text('Show Report Dialog'),
        ),
      ),
    );
  }
}
