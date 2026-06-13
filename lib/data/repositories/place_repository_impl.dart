import '../../domain/entities/place_entity.dart';
import '../../domain/repositories/place_repository.dart';
import '../datasources/place_local_datasource.dart';
import '../datasources/place_remote_datasource.dart';
import '../models/product_model.dart';

class PlaceRepositoryImpl implements PlaceRepository {
  final PlaceRemoteDataSource remoteDataSource;
  final PlaceLocalDataSource localDataSource;

  PlaceRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<List<PlaceEntity>> getPlaces({
    int skip = 0,
    int limit = 12,
    String? category,
  }) async {
    final models = await remoteDataSource.getPlaces(
      skip: skip,
      limit: limit,
      category: category,
    );
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<PlaceEntity> getPlaceById(int id) async {
    final model = await remoteDataSource.getPlaceById(id);
    return model.toEntity();
  }

  @override
  Future<List<PlaceEntity>> searchPlaces(String query) async {
    final models = await remoteDataSource.searchPlaces(query);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<String>> getCategories() async {
    return remoteDataSource.getCategories();
  }

  @override
  Future<List<PlaceEntity>> getFavorites() async {
    final models = localDataSource.getFavorites();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> addToFavorites(PlaceEntity place) async {
    final model = ProductModel.fromEntity(place);
    await localDataSource.addToFavorites(model);
  }

  @override
  Future<void> removeFromFavorites(int id) async {
    await localDataSource.removeFromFavorites(id);
  }

  @override
  Future<bool> isFavorite(int id) async {
    return localDataSource.isFavorite(id);
  }
}

