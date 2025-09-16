import 'package:flutter/material.dart';
import 'package:shopping_list/models/category.dart';

const categories = {
  Categories.vegitables: Category('Vegetables', Color.fromARGB(255, 0, 255, 128)),
  Categories.fruit: Category('Fruit', Color.fromARGB(255, 145, 255, 128)),
  Categories.meat: Category('Meat', Color.fromARGB(255, 255, 102, 0)),
  Categories.dairy: Category('Dairy', Color.fromARGB(255, 0, 208, 255)),
  Categories.carbs: Category('Carbs', Color.fromARGB(255, 255, 204, 0)),
  Categories.sweets: Category('Sweets', Color.fromARGB(255, 255, 128, 192)),
  /*
  
  */
  Categories.spices: Category('Spices', Color.fromARGB(255, 192, 128, 64)),
  Categories.convenience: Category('Convenience', Color.fromARGB(255, 128, 128, 255)),
  Categories.hygiene: Category('Hygiene', Color.fromARGB(255, 0, 128, 192)),
  Categories.other: Category('Other', Color.fromARGB(255, 160, 160, 160)),
};
