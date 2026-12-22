enum MenuCategory {
  burger('Burger'),
  drink('Minuman'),
  snack('Snack');

  const MenuCategory(this.label);

  final String label;
}

class MenuItem {
  const MenuItem({
    required this.id,
    required this.name,
    required this.tagline,
    required this.description,
    required this.price,
    required this.rating,
    required this.category,
    required this.image,
  });

  final String id;
  final String name;
  final String tagline;
  final String description;
  final int price;
  final double rating;
  final MenuCategory category;
  final String image;
}
