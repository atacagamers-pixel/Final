import 'package:uz_travel_app/domain/entities/place_entity.dart';

class ProductModel {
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

  ProductModel({
    required this.id, required this.title, required this.description,
    required this.category, required this.price, required this.discountPercentage,
    required this.rating, required this.stock, required this.brand,
    required this.thumbnail, required this.images, required this.sku,
    required this.reviewCount,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    final reviews = json['reviews'] as List<dynamic>? ?? [];
    final imgs = (json['images'] as List<dynamic>?)?.map((e) => e.toString()).toList()
        ?? [json['thumbnail']?.toString() ?? ''];
    return ProductModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? '',
      description: json['description'] as String? ?? '',
      category: json['category'] as String? ?? '',
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      discountPercentage: (json['discountPercentage'] as num?)?.toDouble() ?? 0.0,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      stock: json['stock'] as int? ?? 0,
      brand: json['brand'] as String? ?? 'Unknown',
      thumbnail: json['thumbnail'] as String? ?? '',
      images: imgs,
      sku: json['sku'] as String? ?? '',
      reviewCount: reviews.length,
    );
  }

  PlaceEntity toEntity() => PlaceEntity(
    id: id, title: title, description: description, category: category,
    price: price, discountPercentage: discountPercentage, rating: rating,
    stock: stock, brand: brand, thumbnail: thumbnail, images: images,
    sku: sku, reviewCount: reviewCount,
  );

  factory ProductModel.fromEntity(PlaceEntity e) => ProductModel(
    id: e.id, title: e.title, description: e.description, category: e.category,
    price: e.price, discountPercentage: e.discountPercentage, rating: e.rating,
    stock: e.stock, brand: e.brand, thumbnail: e.thumbnail, images: e.images,
    sku: e.sku, reviewCount: e.reviewCount,
  );
}
