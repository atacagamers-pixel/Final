import 'package:equatable/equatable.dart';

class PlaceEntity extends Equatable {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discountPercentage;
  final double rating;
  final int stock;
  final String brand;
  final String thumbnail;
  final List<String> images;
  final String sku;
  final int reviewCount;

  const PlaceEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.brand,
    required this.thumbnail,
    required this.images,
    required this.sku,
    required this.reviewCount,
  });

  double get discountedPrice =>
      price - (price * discountPercentage / 100);

  bool get isInStock => stock > 0;

  bool get hasDiscount => discountPercentage > 0;

  String get categoryEmoji {
    const map = {
      'beauty': '💄',
      'fragrances': '🌸',
      'furniture': '🛋️',
      'groceries': '🛒',
      'home-decoration': '🏠',
      'kitchen-accessories': '🍳',
      'laptops': '💻',
      'mens-shirts': '👔',
      'mens-shoes': '👟',
      'mens-watches': '⌚',
      'mobile-accessories': '📱',
      'motorcycle': '🏍️',
      'skin-care': '✨',
      'smartphones': '📲',
      'sports-accessories': '⚽',
      'sunglasses': '🕶️',
      'tablets': '📟',
      'tops': '👕',
      'vehicle': '🚗',
      'womens-bags': '👜',
      'womens-dresses': '👗',
      'womens-jewellery': '💍',
      'womens-shoes': '👠',
      'womens-watches': '⌚',
    };
    return map[category] ?? '🌍';
  }

  @override
  List<Object?> get props => [
        id,
        title,
        description,
        category,
        price,
        discountPercentage,
        rating,
        stock,
        brand,
        thumbnail,
        images,
        sku,
        reviewCount,
      ];

  PlaceEntity copyWith({
    int? id,
    String? title,
    String? description,
    String? category,
    double? price,
    double? discountPercentage,
    double? rating,
    int? stock,
    String? brand,
    String? thumbnail,
    List<String>? images,
    String? sku,
    int? reviewCount,
  }) {
    return PlaceEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      price: price ?? this.price,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      rating: rating ?? this.rating,
      stock: stock ?? this.stock,
      brand: brand ?? this.brand,
      thumbnail: thumbnail ?? this.thumbnail,
      images: images ?? this.images,
      sku: sku ?? this.sku,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }
}

