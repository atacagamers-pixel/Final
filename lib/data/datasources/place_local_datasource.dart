import 'package:uz_travel_app/data/models/product_model.dart';

abstract class PlaceLocalDataSource {
  List<ProductModel> getFavorites();
  Future<void> addToFavorites(ProductModel model);
  Future<void> removeFromFavorites(int id);
  bool isFavorite(int id);
}

class PlaceLocalDataSourceImpl implements PlaceLocalDataSource {
  // In-memory storage (Hive o'rniga)
  final Map<int, ProductModel> _favorites = {};

  @override
  List<ProductModel> getFavorites() => _favorites.values.toList();

  @override
  Future<void> addToFavorites(ProductModel model) async {
    _favorites[model.id] = model;
  }

  @override
  Future<void> removeFromFavorites(int id) async {
    _favorites.remove(id);
  }

  @override
  bool isFavorite(int id) => _favorites.containsKey(id);
}
