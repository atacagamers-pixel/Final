import '../entities/place_entity.dart';

abstract class PlaceRepository {
  Future<List<PlaceEntity>> getPlaces({
    int skip = 0,
    int limit = 12,
    String? category,
  });

  Future<PlaceEntity> getPlaceById(int id);

  Future<List<PlaceEntity>> searchPlaces(String query);

  Future<List<String>> getCategories();

  Future<List<PlaceEntity>> getFavorites();

  Future<void> addToFavorites(PlaceEntity place);

  Future<void> removeFromFavorites(int id);

  Future<bool> isFavorite(int id);
}

