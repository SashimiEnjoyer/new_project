import 'package:flutter/material.dart';

class CategoryModel {
  String name;
  String description;
  Color boxColor;

  CategoryModel({
    required this.name,
    required this.description,
    required this.boxColor,
  });

  static List<CategoryModel> getCategories() {
    return [
      CategoryModel(
        name: "Category 1",
        description: "Description for Category 1",
        boxColor: Colors.red,
      ),
      CategoryModel(
        name: "Category 2",
        description: "Description for Category 2",
        boxColor: Colors.blue,
      ),
      CategoryModel(
        name: "Category 3",
        description: "Description for Category 3",
        boxColor: Colors.green,
      ),
      CategoryModel(
        name: "Category 4",
        description: "Description for Category 4",
        boxColor: Colors.orange,
      ),
      CategoryModel(
        name: "Category 5",
        description: "Description for Category 5",
        boxColor: Colors.purple,
      ),
    ];
  }
}
