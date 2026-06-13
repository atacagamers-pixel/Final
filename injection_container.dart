import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:uz_travel_app/core/constants/app_constants.dart';
import 'package:uz_travel_app/data/datasources/place_local_datasource.dart';
import 'package:uz_travel_app/data/datasources/place_remote_datasource.dart';
import 'package:uz_travel_app/data/repositories/place_repository_impl.dart';
import 'package:uz_travel_app/domain/repositories/place_repository.dart';
import 'package:uz_travel_app/domain/usecases/place_usecases.dart';
import 'package:uz_travel_app/presentation/bloc/places/places_bloc.dart';
import 'package:uz_travel_app/presentation/bloc/search/search_bloc.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  final dio = Dio(BaseOptions(
    baseUrl: AppConstants.baseUrl,
    connectTimeout: const Duration(milliseconds: AppConstants.connectTimeout),
    receiveTimeout: const Duration(milliseconds: AppConstants.receiveTimeout),
    headers: {'Content-Type': 'application/json'},
  ))..interceptors.add(PrettyDioLogger(compact: true, error: true));

  sl.registerSingleton<Dio>(dio);
  sl.registerLazySingleton<PlaceRemoteDataSource>(() => PlaceRemoteDataSourceImpl(sl<Dio>()));
  sl.registerLazySingleton<PlaceLocalDataSource>(() => PlaceLocalDataSourceImpl());
  sl.registerLazySingleton<PlaceRepository>(() => PlaceRepositoryImpl(
    remoteDataSource: sl<PlaceRemoteDataSource>(),
    localDataSource: sl<PlaceLocalDataSource>(),
  ));
  sl.registerLazySingleton(() => GetPlacesUseCase(sl<PlaceRepository>()));
  sl.registerLazySingleton(() => GetPlaceByIdUseCase(sl<PlaceRepository>()));
  sl.registerLazySingleton(() => SearchPlacesUseCase(sl<PlaceRepository>()));
  sl.registerLazySingleton(() => GetCategoriesUseCase(sl<PlaceRepository>()));
  sl.registerLazySingleton(() => GetFavoritesUseCase(sl<PlaceRepository>()));
  sl.registerLazySingleton(() => AddToFavoritesUseCase(sl<PlaceRepository>()));
  sl.registerLazySingleton(() => RemoveFromFavoritesUseCase(sl<PlaceRepository>()));
  sl.registerLazySingleton(() => FilterPlacesUseCase());
  sl.registerLazySingleton(() => GetRecommendationsUseCase());
  sl.registerFactory(() => PlacesBloc(
    getPlaces: sl<GetPlacesUseCase>(),
    getFavorites: sl<GetFavoritesUseCase>(),
    addToFavorites: sl<AddToFavoritesUseCase>(),
    removeFromFavorites: sl<RemoveFromFavoritesUseCase>(),
    filterPlaces: sl<FilterPlacesUseCase>(),
    getRecommendations: sl<GetRecommendationsUseCase>(),
  ));
  sl.registerFactory(() => SearchBloc(searchPlaces: sl<SearchPlacesUseCase>()));
}
