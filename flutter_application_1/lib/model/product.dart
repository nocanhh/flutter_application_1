class Product {
  int id;
  String title;
  double price;
  String description;
  String category;
  String image;
  //Rating rating;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    //required this.rating,
  });
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? 0,
      title: json['title'] ?? "",
      price: json['price'] ?? 0,
      description: json['description'] ?? "",
      category: json['category'] ?? "",
      image: json['image'] ?? "",
      //rating: Rating.fromJson(json['rating']),
    );
  }
}

// mở thằng rating để chạy code được

class Rating {
  double rate;
  int count;

  Rating({required this.rate, required this.count});
}
