import '../entities/place_entity.dart';
import '../repositories/place_repository.dart';

/// Joylarni olish use case
class GetPlacesUseCase {
  final PlaceRepository repository;
  GetPlacesUseCase(this.repository);

  Future<List<PlaceEntity>> call({
    int skip = 0,
    int limit = 12,
    String? category,
  }) =>
      repository.getPlaces(skip: skip, limit: limit, category: category);
}

/// Bitta joy ma'lumotini olish
class GetPlaceByIdUseCase {
  final PlaceRepository repository;
  GetPlaceByIdUseCase(this.repository);

  Future<PlaceEntity> call(int id) => repository.getPlaceById(id);
}

/// Qidiruv use case
class SearchPlacesUseCase {
  final PlaceRepository repository;
  SearchPlacesUseCase(this.repository);

  Future<List<PlaceEntity>> call(String query) =>
      repository.searchPlaces(query);
}

/// Kategoriyalar
class GetCategoriesUseCase {
  final PlaceRepository repository;
  GetCategoriesUseCase(this.repository);

  Future<List<String>> call() => repository.getCategories();
}

/// Sevimlilarni olish
class GetFavoritesUseCase {
  final PlaceRepository repository;
  GetFavoritesUseCase(this.repository);

  Future<List<PlaceEntity>> call() => repository.getFavorites();
}

/// Sevimlilarga qo'shish
class AddToFavoritesUseCase {
  final PlaceRepository repository;
  AddToFavoritesUseCase(this.repository);

  Future<void> call(PlaceEntity place) => repository.addToFavorites(place);
}

/// Sevimlilardan o'chirish
class RemoveFromFavoritesUseCase {
  final PlaceRepository repository;
  RemoveFromFavoritesUseCase(this.repository);

  Future<void> call(int id) => repository.removeFromFavorites(id);
}

/// Sevimlilik holatini tekshirish
class IsFavoriteUseCase {
  final PlaceRepository repository;
  IsFavoriteUseCase(this.repository);

  Future<bool> call(int id) => repository.isFavorite(id);
}

/// Filtrlash algoritmi (pure Dart, testlanishi oson)
class FilterPlacesUseCase {
  /// Joylarni bir nechta mezon bo'yicha filtrlaydi.
  /// Vaqt murakkabligi: O(n) — n ta joy uchun chiziqli.
  List<PlaceEntity> call(
    List<PlaceEntity> places, {
    String? category,
    double? minRating,
    double? minPrice,
    double? maxPrice,
    SortOption sort = SortOption.none,
  }) {
    var filtered = places.where((place) {
      final categoryMatch =
          category == null || category == 'All' || place.category == category;
      final ratingMatch =
          minRating == null || place.rating >= minRating;
      final minPriceMatch =
          minPrice == null || place.price >= minPrice;
      final maxPriceMatch =
          maxPrice == null || place.price <= maxPrice;

      return categoryMatch && ratingMatch && minPriceMatch && maxPriceMatch;
    }).toList();

    switch (sort) {
      case SortOption.ratingDesc:
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case SortOption.priceAsc:
        filtered.sort((a, b) => a.price.compareTo(b.price));
        break;
      case SortOption.priceDesc:
        filtered.sort((a, b) => b.price.compareTo(a.price));
        break;
      case SortOption.nameAsc:
        filtered.sort((a, b) => a.title.compareTo(b.title));
        break;
      case SortOption.none:
        break;
    }

    return filtered;
  }
}

enum SortOption { none, ratingDesc, priceAsc, priceDesc, nameAsc }

/// Tavsiya algoritmi
class GetRecommendationsUseCase {
  /// Foydalanuvchi ko'rgan joylar tarixiga asoslanib tavsiyalar beradi.
  /// Vaqt murakkabligi: O(h + n) — h: tarix, n: barcha joylar.
  List<PlaceEntity> call(
    List<PlaceEntity> allPlaces,
    List<int> viewedIds,
  ) {
    if (viewedIds.isEmpty) {
      // Tarix yo'q bo'lsa — yuqori reytingli joylarni qaytarish
      final sorted = List<PlaceEntity>.from(allPlaces)
        ..sort((a, b) => b.rating.compareTo(a.rating));
      return sorted.take(6).toList();
    }

    // 1. Ko'rilgan joylar kategoriyasini hisoblash
    final viewedPlaces = allPlaces.where((p) => viewedIds.contains(p.id));
    final categoryCounts = <String, int>{};
    for (final place in viewedPlaces) {
      categoryCounts[place.category] =
          (categoryCounts[place.category] ?? 0) + 1;
    }

    // 2. Eng sevimli kategoriyani topish
    if (categoryCounts.isEmpty) return allPlaces.take(6).toList();
    final favoriteCategory = categoryCounts.entries
        .reduce((a, b) => a.value > b.value ? a : b)
        .key;

    // 3. Ko'rilmagan va sevimli kategoriyadagi joylar
    final recommendations = allPlaces
        .where((p) =>
            !viewedIds.contains(p.id) && p.category == favoriteCategory)
        .toList()
      ..sort((a, b) => b.rating.compareTo(a.rating));

    return recommendations.take(6).toList();
  }
}

