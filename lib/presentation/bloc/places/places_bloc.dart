import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uz_travel_app/domain/entities/place_entity.dart';
import 'package:uz_travel_app/domain/usecases/place_usecases.dart';

abstract class PlacesEvent extends Equatable {
  const PlacesEvent();
  @override
  List<Object?> get props => [];
}

class LoadPlaces extends PlacesEvent {
  final String? category;
  final bool refresh;
  const LoadPlaces({this.category, this.refresh = false});
  @override
  List<Object?> get props => [category, refresh];
}

class LoadMorePlaces extends PlacesEvent {
  const LoadMorePlaces();
}

class ApplyFilter extends PlacesEvent {
  final String? category;
  final double? minRating;
  final double? minPrice;
  final double? maxPrice;
  final SortOption sort;
  const ApplyFilter({this.category, this.minRating, this.minPrice, this.maxPrice, this.sort = SortOption.none});
  @override
  List<Object?> get props => [category, minRating, minPrice, maxPrice, sort];
}

class ClearFilter extends PlacesEvent {
  const ClearFilter();
}

class ToggleFavorite extends PlacesEvent {
  final PlaceEntity place;
  const ToggleFavorite(this.place);
  @override
  List<Object?> get props => [place];
}

class LoadFavorites extends PlacesEvent {
  const LoadFavorites();
}

abstract class PlacesState extends Equatable {
  const PlacesState();
  @override
  List<Object?> get props => [];
}

class PlacesInitial extends PlacesState {
  const PlacesInitial();
}

class PlacesLoading extends PlacesState {
  const PlacesLoading();
}

class PlacesLoaded extends PlacesState {
  final List<PlaceEntity> places;
  final List<PlaceEntity> filtered;
  final List<PlaceEntity> favorites;
  final List<PlaceEntity> recommended;
  final bool hasMore;
  final bool isLoadingMore;
  final String? activeCategory;
  final SortOption activeSort;
  final double? activeMinRating;
  final double? activeMinPrice;
  final double? activeMaxPrice;

  const PlacesLoaded({
    required this.places,
    required this.filtered,
    required this.favorites,
    required this.recommended,
    this.hasMore = true,
    this.isLoadingMore = false,
    this.activeCategory,
    this.activeSort = SortOption.none,
    this.activeMinRating,
    this.activeMinPrice,
    this.activeMaxPrice,
  });

  bool get hasActiveFilter =>
      activeCategory != null || activeMinRating != null ||
      activeMinPrice != null || activeMaxPrice != null || activeSort != SortOption.none;

  PlacesLoaded copyWith({
    List<PlaceEntity>? places, List<PlaceEntity>? filtered,
    List<PlaceEntity>? favorites, List<PlaceEntity>? recommended,
    bool? hasMore, bool? isLoadingMore, String? activeCategory,
    SortOption? activeSort, double? activeMinRating,
    double? activeMinPrice, double? activeMaxPrice,
  }) {
    return PlacesLoaded(
      places: places ?? this.places,
      filtered: filtered ?? this.filtered,
      favorites: favorites ?? this.favorites,
      recommended: recommended ?? this.recommended,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      activeCategory: activeCategory ?? this.activeCategory,
      activeSort: activeSort ?? this.activeSort,
      activeMinRating: activeMinRating ?? this.activeMinRating,
      activeMinPrice: activeMinPrice ?? this.activeMinPrice,
      activeMaxPrice: activeMaxPrice ?? this.activeMaxPrice,
    );
  }

  @override
  List<Object?> get props => [places, filtered, favorites, recommended,
      hasMore, isLoadingMore, activeCategory, activeSort,
      activeMinRating, activeMinPrice, activeMaxPrice];
}

class PlacesError extends PlacesState {
  final String message;
  const PlacesError(this.message);
  @override
  List<Object?> get props => [message];
}

class PlacesBloc extends Bloc<PlacesEvent, PlacesState> {
  final GetPlacesUseCase getPlaces;
  final GetFavoritesUseCase getFavorites;
  final AddToFavoritesUseCase addToFavorites;
  final RemoveFromFavoritesUseCase removeFromFavorites;
  final FilterPlacesUseCase filterPlaces;
  final GetRecommendationsUseCase getRecommendations;

  static const int _pageSize = 12;
  int _currentSkip = 0;
  final List<int> _viewedIds = [];

  PlacesBloc({
    required this.getPlaces, required this.getFavorites,
    required this.addToFavorites, required this.removeFromFavorites,
    required this.filterPlaces, required this.getRecommendations,
  }) : super(const PlacesInitial()) {
    on<LoadPlaces>(_onLoadPlaces);
    on<LoadMorePlaces>(_onLoadMore);
    on<ApplyFilter>(_onApplyFilter);
    on<ClearFilter>(_onClearFilter);
    on<ToggleFavorite>(_onToggleFavorite);
    on<LoadFavorites>(_onLoadFavorites);
  }

  Future<void> _onLoadPlaces(LoadPlaces event, Emitter<PlacesState> emit) async {
    emit(const PlacesLoading());
    try {
      _currentSkip = 0;
      final places = await getPlaces(skip: 0, limit: _pageSize)
          .timeout(const Duration(seconds: 10));
      final favs = await getFavorites();
      final recommended = getRecommendations(places, _viewedIds);
      emit(PlacesLoaded(
        places: places, filtered: places, favorites: favs,
        recommended: recommended, hasMore: places.length >= _pageSize,
      ));
      _currentSkip = places.length;
    } catch (e) {
      emit(PlacesError('Internet aloqasini tekshiring: ${e.toString().substring(0, 50)}'));
    }
  }

  Future<void> _onLoadMore(LoadMorePlaces event, Emitter<PlacesState> emit) async {
    final current = state;
    if (current is! PlacesLoaded || !current.hasMore || current.isLoadingMore) return;
    emit(current.copyWith(isLoadingMore: true));
    try {
      final more = await getPlaces(skip: _currentSkip, limit: _pageSize)
          .timeout(const Duration(seconds: 10));
      final allPlaces = [...current.places, ...more];
      _currentSkip += more.length;
      final newFiltered = filterPlaces(allPlaces,
          category: current.activeCategory, minRating: current.activeMinRating,
          minPrice: current.activeMinPrice, maxPrice: current.activeMaxPrice,
          sort: current.activeSort);
      emit(current.copyWith(places: allPlaces, filtered: newFiltered,
          hasMore: more.length >= _pageSize, isLoadingMore: false));
    } catch (e) {
      emit(current.copyWith(isLoadingMore: false));
    }
  }

  void _onApplyFilter(ApplyFilter event, Emitter<PlacesState> emit) {
    final current = state;
    if (current is! PlacesLoaded) return;
    final newFiltered = filterPlaces(current.places,
        category: event.category, minRating: event.minRating,
        minPrice: event.minPrice, maxPrice: event.maxPrice, sort: event.sort);
    emit(current.copyWith(filtered: newFiltered, activeCategory: event.category,
        activeSort: event.sort, activeMinRating: event.minRating,
        activeMinPrice: event.minPrice, activeMaxPrice: event.maxPrice));
  }

  void _onClearFilter(ClearFilter event, Emitter<PlacesState> emit) {
    final current = state;
    if (current is! PlacesLoaded) return;
    emit(PlacesLoaded(places: current.places, filtered: current.places,
        favorites: current.favorites, recommended: current.recommended,
        hasMore: current.hasMore));
  }

  Future<void> _onToggleFavorite(ToggleFavorite event, Emitter<PlacesState> emit) async {
    final current = state;
    if (current is! PlacesLoaded) return;
    final isFav = current.favorites.any((f) => f.id == event.place.id);
    List<PlaceEntity> updatedFavs;
    if (isFav) {
      await removeFromFavorites(event.place.id);
      updatedFavs = current.favorites.where((f) => f.id != event.place.id).toList();
    } else {
      await addToFavorites(event.place);
      updatedFavs = [...current.favorites, event.place];
    }
    emit(current.copyWith(favorites: updatedFavs));
  }

  Future<void> _onLoadFavorites(LoadFavorites event, Emitter<PlacesState> emit) async {
    final current = state;
    if (current is! PlacesLoaded) return;
    final favs = await getFavorites();
    emit(current.copyWith(favorites: favs));
  }

  void markViewed(int id) {
    if (!_viewedIds.contains(id)) _viewedIds.add(id);
  }
}
