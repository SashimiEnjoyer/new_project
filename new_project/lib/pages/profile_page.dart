import 'package:flutter/material.dart';
import 'contact_page.dart'; // Import the file he
import 'package:new_project/widgets/my_appBarr.dart';
import 'package:new_project/widgets/my_navBar.dart';

class profile_page extends StatelessWidget {
  const profile_page({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MyAppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Welcome to your profile!"),
            const SizedBox(height: 10), // Adds a little space between buttons
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ContactPage()),
                );
              },
              child: const Text("Contact Us"),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MyNavbar(initialIndex: 2),
    );
  }
}
