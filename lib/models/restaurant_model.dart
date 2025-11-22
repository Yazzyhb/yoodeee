class Restaurant {
  final String id;
  final String name;
  final String restaurantName;
  final String address;
  final String description;
  final String price;
  final String discount;
  final String category;
  final List<String> tags;
  final String image;
  final double? rating;
  final String? distance;

  Restaurant({
    required this.id,
    required this.name,
    required this.restaurantName,
    required this.address,
    required this.description,
    required this.price,
    required this.discount,
    required this.category,
    required this.tags,
    required this.image,
    this.rating,
    this.distance,
  });
}
