import 'package:flutter/material.dart';
import 'package:new_project/pages/starter_page.dart';
import 'package:new_project/pages/contact_page.dart'; // Import the file here
import 'package:new_project/pages/profile_page.dart'; // Import the file here

class MyNavbar extends StatefulWidget {
  final int initialIndex;
  const MyNavbar({super.key, required this.initialIndex});

  @override
  State<MyNavbar> createState() => _MyNavbarState();
}

class _MyNavbarState extends State<MyNavbar> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex; // Set the starting point
  }

  void _onItemTapped(int index) {
    if (index == _selectedIndex) {
      return; // Do nothing if the same item is tapped
    }

    setState(() {
      _selectedIndex = index;
    });

    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => StarterPage()),
      );
    } else if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const ContactPage()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const profile_page()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return my_navbar(context);
  }

  BottomNavigationBar my_navbar(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: _selectedIndex, // This highlights the icon
      //selectedItemColor: Colors.green, // Color of the active icon
      //unselectedItemColor: Colors.grey, // Color of inactive icons
      fixedColor: Colors.green,
      items: const [
        BottomNavigationBarItem(label: "Home", icon: Icon(Icons.home)),
        BottomNavigationBarItem(
          label: "Contact Us",
          icon: Icon(Icons.contact_page),
        ),
        BottomNavigationBarItem(
          label: "Profile",
          icon: Icon(Icons.account_circle),
        ),
      ],
      onTap: _onItemTapped,
    );
  }
}
