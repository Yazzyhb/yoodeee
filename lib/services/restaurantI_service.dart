import '../models/restaurantI_model.dart';

class RestaurantService {
  static List<RestaurantModel> restaurants = [
    RestaurantModel(
      name: "La Pietra",
      phone: "+213 54 90 23 123",
      address: "Baba hassen, Alger",
      image: "assets/images/pietra.jpg",
      category: "Italien",
    ),
    RestaurantModel(
      name: "LaNapolitana",
      phone: "+213 55 22 44 77",
      address: "Bab El Zouar, Alger",
      image: "assets/images/napoli.jpg",
      category: "Italien",
    ),
    RestaurantModel(
      name: "La Bella",
      phone: "+213 79 44 20 11",
      address: "Grande Poste, Alger",
      image: "assets/images/bella.jpg",
      category: "Italien",
    ),

    // Tacos
    RestaurantModel(
      name: "Tacos World",
      phone: "+213 54 99 88 77",
      address: "Bab Ezzouar, Alger",
      image: "assets/images/tacos1.jpg",
      category: "Tacos",
    ),
    RestaurantModel(
      name: "Tacos King",
      phone: "+213 55 33 44 22",
      address: "Kouba, Alger",
      image: "assets/images/tacos2.png",
      category: "Tacos",
    ),
      RestaurantModel(
      name: "Prince Tacos",
      phone: "+213 55 33 44 22",
      address: "Bab El Zouar, Alger",
      image: "assets/images/tacos3.jpg",
      category: "Tacos",
    ),

    // Pizza
    RestaurantModel(
      name: "Pizza Bella",
      phone: "+213 54 88 77 66",
      address: "El Harrach, Alger",
      image: "assets/images/pizza1.png",
      category: "Pizza",
    ),
     RestaurantModel(
      name: "Savannah",
      phone: "+213 54 88 77 66",
      address: "Cheraga, Alger",
      image: "assets/images/pizza2.png",
      category: "Pizza",
    ),
     RestaurantModel(
      name: "Pizza Fort",
      phone: "+213 54 88 77 66",
      address: "Didouche Mourad, Alger",
      image: "assets/images/pizza3.png",
      category: "Pizza",
    ),

    // Matcha
    RestaurantModel(
      name: "Matcha House",
      phone: "+213 55 66 77 88",
      address: "Birkhadem, Alger",
      image: "assets/images/matcha1.png",
      category: "Matcha",
    ),
     RestaurantModel(
      name: "Kingston",
      phone: "+213 55 66 77 88",
      address: "Bab El zouar, Alger",
      image: "assets/images/matcha2.png",
      category: "Matcha",
    ),
     RestaurantModel(
      name: "Mouima Matcha",
      phone: "+213 55 66 77 88",
      address: "Hydra, Alger",
      image: "assets/images/matcha3.jpg",
      category: "Matcha",
    ),

    // Turque
    RestaurantModel(
      name: "Turque Délice",
      phone: "+213 54 77 88 99",
      address: "Hydra, Alger",
      image: "assets/images/turc1.jpg",
      category: "Turque",
    ),
     RestaurantModel(
      name: "Konak",
      phone: "+213 54 77 88 99",
      address: "El Achour, Alger",
      image: "assets/images/turc2.png",
      category: "Turque",
    ),
     RestaurantModel(
      name: "Tabaq Istanbul",
      phone: "+213 54 77 88 99",
      address: "Hydra, Alger",
      image: "assets/images/turc3.png",
      category: "Turque",
    ),

    // Milkshake
    RestaurantModel(
      name: "Milkshake Mania",
      phone: "+213 55 11 22 33",
      address: "Bab El Oued, Alger",
      image: "assets/images/milkshake1.png",
      category: "Milkshake",
    ),
    RestaurantModel(
      name: "Gofrino",
      phone: "+213 55 11 22 33",
      address: "Hussein Dey, Alger",
      image: "assets/images/milkshake2.jpg",
      category: "Milkshake",
    ),
    RestaurantModel(
      name: "Le Monegasque",
      phone: "+213 55 11 22 33",
      address: "Ain Lah, Alger",
      image: "assets/images/milkshake3.png",
      category: "Milkshake",
    ),

    // Smoothie
    RestaurantModel(
      name: "Smoothie Bar",
      phone: "+213 54 22 33 44",
      address: "El Madania, Alger",
      image: "assets/images/smoothie1.jpg",
      category: "Smoothie",
    ),
    RestaurantModel(
      name: "Softy",
      phone: "+213 54 22 33 44",
      address: "Ben Aknoun, Alger",
      image: "assets/images/smoothie2.jpg",
      category: "Smoothie",
    ),

    RestaurantModel(
      name: "Fruitella",
      phone: "+213 54 22 33 44",
      address: "El Madania, Alger",
      image: "assets/images/smoothie3.jpg",
      category: "Smoothie",
    ),

    // Glaces
    RestaurantModel(
      name: "Glaces Paradis",
      phone: "+213 55 44 55 66",
      address: "Hydra, Alger",
      image: "assets/images/glaces1.png",
      category: "Glaces",
    ),
    RestaurantModel(
      name: "Gelato",
      phone: "+213 55 44 55 66",
      address: "Hydra, Alger",
      image: "assets/images/glaces2.jpg",
      category: "Glaces",
    ),
    RestaurantModel(
      name: "Amarena",
      phone: "+213 55 44 55 66",
      address: "Hydra, Alger",
      image: "assets/images/glaces3.png",
      category: "Glaces",
    ),

    // Brunch
    RestaurantModel(
      name: "Brunch Café",
      phone: "+213 54 33 44 55",
      address: "Birkhadem, Alger",
      image: "assets/images/brunch1.jpg",
      category: "Brunch",
    ),
     // Brunch
    RestaurantModel(
      name: "Season Rooftop",
      phone: "+213 54 33 44 55",
      address: "Hydra, Alger",
      image: "assets/images/brunch2.jpg",
      category: "Brunch",
    ),
     // Brunch
    RestaurantModel(
      name: "Lunchy",
      phone: "+213 54 33 44 55",
      address: "Draria, Alger",
      image: "assets/images/brunch3.png",
      category: "Brunch",
    ),

    // Indien
    RestaurantModel(
      name: "Indian Tandoor",
      phone: "+213 55 66 44 33",
      address: "Bab Ezzouar, Alger",
      image: "assets/images/indien1.png",
      category: "Indien",
    ),
    RestaurantModel(
      name: "Taste Of India",
      phone: "+213 55 66 44 33",
      address: "Bab Ezzouar, Alger",
      image: "assets/images/indien2.jpg",
      category: "Indien",
    ),
    RestaurantModel(
      name: "Papadum",
      phone: "+213 55 66 44 33",
      address: "El Biar, Alger",
      image: "assets/images/indien3.png",
      category: "Indien",
    ),

    // Iced Coffee
    RestaurantModel(
      name: "Iced Coffee House",
      phone: "+213 54 11 22 33",
      address: "El Harrach, Alger",
      image: "assets/images/iced1.jpg",
      category: "Iced Coffee",
    ),
    RestaurantModel(
      name: "The Brunch Box",
      phone: "+213 54 11 22 33",
      address: "El Harrach, Alger",
      image: "assets/images/iced2.png",
      category: "Iced Coffee",
    ),
    RestaurantModel(
      name: "Terracotta",
      phone: "+213 54 11 22 33",
      address: "Kouba, Alger",
      image: "assets/images/iced3.jpg",
      category: "Iced Coffee",
    ),

    // Sushi
    RestaurantModel(
      name: "Sushi World",
      phone: "+213 55 33 44 22",
      address: "Baba Hassen, Alger",
      image: "assets/images/suchi1.png",
      category: "Sushi",
    ),
    RestaurantModel(
      name: "Yuko Suchi",
      phone: "+213 55 33 44 22",
      address: "Alger Centre, Alger",
      image: "assets/images/suchi2.png",
      category: "Sushi",
    ),
    RestaurantModel(
      name: "Sushima",
      phone: "+213 55 33 44 22",
      address: "Hydra, Alger",
      image: "assets/images/suchi3.png",
      category: "Sushi",
    ),
  ];

  static List<RestaurantModel> getRestaurantsByCategory(String category) {
    return restaurants
        .where((r) => r.category == category)
        .take(3)
        .toList();
  }
}
