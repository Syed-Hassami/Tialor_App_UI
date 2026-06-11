class ReviewModel {
  final String userName;
  final double rating;

  ReviewModel({
    required this.userName,
    required this.rating,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      userName: json['userName'],
      rating: json['rating'].toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userName': userName,
      'rating': rating,
    };
  }
}
class ProductModel {
  final int id;
  final String title;
  final List<ReviewModel> reviews;

  ProductModel({
    required this.id,
    required this.title,
    required this.reviews,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'],
      title: json['title'],
      reviews: (json['reviews'] as List)
          .map((e) => ReviewModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'reviews': reviews.map((e) => e.toJson()).toList(),
    };
  }
}