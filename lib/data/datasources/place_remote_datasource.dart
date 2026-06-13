import 'package:dio/dio.dart';
import '../../core/constants/app_constants.dart';
import '../models/product_model.dart';

abstract class PlaceRemoteDataSource {
  Future<List<ProductModel>> getPlaces({
    int skip = 0,
    int limit = 12,
    String? category,
  });
  Future<ProductModel> getPlaceById(int id);
  Future<List<ProductModel>> searchPlaces(String query);
  Future<List<String>> getCategories();
}

class PlaceRemoteDataSourceImpl implements PlaceRemoteDataSource {
  final Dio dio;

  PlaceRemoteDataSourceImpl(this.dio);

  @override
  Future<List<ProductModel>> getPlaces({
    int skip = 0,
    int limit = 12,
    String? category,
  }) async {
    final String endpoint = (category != null && category != 'All')
        ? '${AppConstants.productsEndpoint}/category/$category'
        : AppConstants.productsEndpoint;

    final response = await dio.get(
      endpoint,
      queryParameters: {
        'limit': limit,
        'skip': skip,
        'select': 'id,title,description,price,discountPercentage,rating,stock,brand,category,thumbnail,images,sku,reviews',
      },
    );

    final List<dynamic> products = response.data['products'] as List;
    return products
        .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<ProductModel> getPlaceById(int id) async {
    final response = await dio.get('${AppConstants.productsEndpoint}/$id');
    return ProductModel.fromJson(response.data as Map<String, dynamic>);
  }

  @override
  Future<List<ProductModel>> searchPlaces(String query) async {
    final response = await dio.get(
      '${AppConstants.productsEndpoint}/search',
      queryParameters: {'q': query, 'limit': 20},
    );
    final List<dynamic> products = response.data['products'] as List;
    return products
        .map((json) => ProductModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<String>> getCategories() async {
    final response = await dio.get(
      '${AppConstants.categoriesEndpoint}',
    );
    final List<dynamic> cats = response.data as List;
    return cats.map((c) {
      if (c is Map) return c['slug']?.toString() ?? '';
      return c.toString();
    }).where((s) => s.isNotEmpty).toList();
  }
}

