import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whatshapp/Homepage.dart';
import 'package:whatshapp/WhatsappStatusApp.dart';
import 'package:whatshapp/listofcall.dart';

class Nav extends StatefulWidget {
  const Nav({super.key});

  @override
  State<Nav> createState() => _NavState();
}

class _NavState extends State<Nav> {
  var selected = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
       body: Column(
        children: [
          Expanded(
            child: Container(
              width: MediaQuery.of(context).size.width,
              child: (selected == 0) ? HomePage() : (selected == 1) ? ListOfCall (): (selected ==2)?StatusScreen() : Nav(),
            ),
          ),
          Container(
            width: MediaQuery.of(context).size.width,
            decoration: BoxDecoration(
              color: Colors.white30,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                buildNavItem(0, Icons.message, "Chat"),
                buildNavItem(1,Icons.call,"Call"),
                buildNavItem(2,Icons.update_sharp,"Status"),


              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget buildNavItem(int index, IconData icon, String label) {
    bool isSelected = selected == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selected = index;
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(vertical: 10, horizontal: 20),
        decoration: BoxDecoration(
          color: isSelected ? Colors.purple.withOpacity(0.1) : Colors.transparent,
          borderRadius: BorderRadius.circular(30),
        ),
        child: Column(
          children: [
            Icon(icon, color: isSelected ? Colors.purple : Colors.red),
            Text(
              label,
              style: TextStyle(color: isSelected ? Colors.purple : Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
