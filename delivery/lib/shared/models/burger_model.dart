class BurgerModel {
  final String id;
  final String name;
  final String restaurant;
  final String imagePath;
  final double rating;
  final String description;
  final String time;
  final double price;

  BurgerModel({
    required this.id,
    required this.name,
    required this.restaurant,
    required this.imagePath,
    required this.rating,
    required this.description,
    required this.time,
    required this.price,
  });
}

final List<BurgerModel> mockBurgers = [
  BurgerModel(
    id: '1',
    name: "Cheeseburger Wendy's Burger",
    restaurant: "Wendy's",
    imagePath: 'assets/images/burger_cheese.png',
    rating: 4.9,
    description: "The Cheeseburger Wendy's Burger is a classic fast food burger that packs a punch of flavor in every bite. Made with a juicy beef patty cooked to perfection, it's topped with melted American cheese, crispy lettuce, ripe tomato, and crunchy pickles.",
    time: "26 mins",
    price: 8.24,
  ),
  BurgerModel(
    id: '2',
    name: "Hamburger Veggie Burger",
    restaurant: "Veggie Grill",
    imagePath: 'assets/images/burger_veggie.png',
    rating: 4.8,
    description: "A delicious plant-based patty with fresh veggies and special sauce.",
    time: "20 mins",
    price: 9.99,
  ),
  BurgerModel(
    id: '3',
    name: "Hamburger Chicken Burger",
    restaurant: "KFC",
    imagePath: 'assets/images/burger_chicken.png',
    rating: 4.6,
    description: "Crispy chicken breast with lettuce and mayo.",
    time: "15 mins",
    price: 7.50,
  ),
  BurgerModel(
    id: '4',
    name: "Hamburger Fried Chicken Burger",
    restaurant: "Popeyes",
    imagePath: 'assets/images/burger_fried_chicken.png',
    rating: 4.5,
    description: "Spicy fried chicken with pickles and spicy mayo.",
    time: "22 mins",
    price: 8.99,
  ),
];
