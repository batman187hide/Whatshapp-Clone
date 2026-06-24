import 'package:flutter/material.dart';

class CameraPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Container(
            // This is where the camera preview would go
            color: Colors.black,
            child: Center(
              child: Text(
                'Camera Preview',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconButton(
                    icon: Icon(Icons.flash_off, color: Colors.white, size: 30),
                    onPressed: () {
                      // Handle flash mode toggle
                    },
                  ),
                  GestureDetector(
                    onTap: () {
                      // Handle capture photo
                    },
                    child: Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.camera_alt, color: Colors.black, size: 40),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.switch_camera, color: Colors.white, size: 30),
                    onPressed: () {
                      // Handle camera switch
                    },
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: Colors.white, size: 30),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
