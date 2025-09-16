import 'package:shopping_list/models/categories.dart';
import 'package:shopping_list/models/category.dart';
import 'package:shopping_list/models/grocery_item.dart';

final groceryItems = [
  GroceryItem(id: 'a', name: "Potatoes", quantity: 1, category: categories[Categories.carbs]!),
  GroceryItem(id: 'b', name: "Bananas", quantity: 12, category: categories[Categories.fruit]!),
    GroceryItem(id: 'c', name: "Milk", quantity: 24, category: categories[Categories.dairy]!),
  GroceryItem(id: 'd', name: "Room Freshner", quantity: 26, category: categories[Categories.hygiene]!),
    GroceryItem(id: 'e', name: "Hehehe", quantity: 28, category: categories[Categories.meat]!),
  GroceryItem(id: 'f', name: "Asparagus", quantity: 29, category: categories[Categories.vegitables]!),
    GroceryItem(id: 'g', name: "Candies", quantity: 30, category: categories[Categories.sweets]!),
  GroceryItem(id: 'h', name: "Cap", quantity: 31, category: categories[Categories.other]!),
  
];