import 'package:flutter/material.dart';
import 'package:new_project/widgets/my_appBarr.dart';
import 'package:new_project/widgets/my_navBar.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MyAppBar(),
      body: const Center(child: Text("Email us at: support@example.com")),
      bottomNavigationBar: MyNavbar(initialIndex: 1),
    );
  }
}
