import 'package:flutter/material.dart';
import 'package:new_project/models/category_model.dart';
import 'package:new_project/widgets/my_appBarr.dart'; // Import the MyAppBar widget
import 'package:new_project/widgets/my_navBar.dart'; // Import the MyNavbar widget

class StarterPage extends StatelessWidget {
  StarterPage({super.key});

  List<CategoryModel> categories = [];

  void getCategories() {
    categories = CategoryModel.getCategories();
  }

  @override
  Widget build(BuildContext context) {
    getCategories();
    return Scaffold(
      appBar: const MyAppBar(), // Use the MyAppBar widget here
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(
              height: 20,
            ), // Adds space between the app bar and text
            const Text("Welcome to the Starter Page!"),
            const SizedBox(
              height: 20,
            ), // Adds space between the text and input field
            InputField(),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Text(
                    "Category",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                categorySelections(),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: MyNavbar(initialIndex: 0),
    );
  }

  Container categorySelections() {
    return Container(
      height: 150,
      color: Colors.white,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        separatorBuilder: (context, index) => SizedBox(width: 10),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          return Container(
            width: 120,
            decoration: BoxDecoration(
              color: categories[index].boxColor,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Center(
              child: Text(
                categories[index].name,
                style: TextStyle(color: Colors.white),
              ),
            ),
          );
        },
      ),
    );
  }

  Container InputField() {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          hintText: "John Doe",
          hintStyle: TextStyle(color: Colors.grey),
          filled: true,
          fillColor: Colors.white,
          prefixIcon: Icon(Icons.person),
          suffixIcon: Container(
            width: 10,
            child: IntrinsicHeight(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  VerticalDivider(
                    color: Colors.grey,
                    indent: 10,
                    endIndent: 10,
                    thickness: 1,
                    width: 1,
                  ),
                  Icon(Icons.check, color: Colors.green),
                  SizedBox(width: 8),
                ],
              ),
            ),
          ),
          contentPadding: EdgeInsets.all(15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}
