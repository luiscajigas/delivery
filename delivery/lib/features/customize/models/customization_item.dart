import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class CustomizationItem {
  final String name;
  final String imagePath;
  final double price;

  CustomizationItem({
    required this.name,
    required this.imagePath,
    this.price = 0.0,
  });
}

final List<CustomizationItem> toppings = [
  CustomizationItem(name: 'Tomato', imagePath: 'assets/images/topping_tomato.png'),
  CustomizationItem(name: 'Onions', imagePath: 'assets/images/topping_onions.png'),
  CustomizationItem(name: 'Pickles', imagePath: 'assets/images/topping_pickles.png'),
  CustomizationItem(name: 'Bacons', imagePath: 'assets/images/topping_bacons.png'),
];

final List<CustomizationItem> sideOptions = [
  CustomizationItem(name: 'Fries', imagePath: 'assets/images/side_fries.png'),
  CustomizationItem(name: 'Coleslaw', imagePath: 'assets/images/side_coleslaw.png'),
  CustomizationItem(name: 'Salad', imagePath: 'assets/images/side_salad.png'),
  CustomizationItem(name: 'Onion', imagePath: 'assets/images/side_onion.png'),
];
