class Product {
  final String name;
  final String category;
  final double? price;

  Product(this.name, this.category, [this.price]);

  @override
  String toString() =>
      'Product($name, $category${price != null ? ", $price" : ""})';
}

// Bài 7
Map<String, List<Product>> groupProductsByCategory(List<Product>? products) {
  if (products == null || products.isEmpty) return {};

  Map<String, List<Product>> grouped = {};

  for (var product in products) {
    if (!grouped.containsKey(product.category)) {
      grouped[product.category] = [];
    }
    grouped[product.category]!.add(product);
  }

  return grouped;
}

// Bài 8
List<int> findIntersection(List<int>? list1, List<int>? list2) {
  if (list1 == null || list2 == null || list1.isEmpty || list2.isEmpty) {
    return [];
  }

  Set<int> set1 = list1.toSet();
  Set<int> set2 = list2.toSet();

  return set1.intersection(set2).toList();
}
