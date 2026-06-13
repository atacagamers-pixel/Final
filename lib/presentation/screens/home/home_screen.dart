import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/app_theme.dart';
import '../../../domain/entities/place_entity.dart';
import '../../bloc/places/places_bloc.dart';
import '../../widgets/place_card.dart';
import '../search/search_screen.dart';
import 'widgets/category_filter.dart';
import 'widgets/filter_sheet.dart';
import 'widgets/home_banner.dart';
import 'widgets/section_header.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();
  bool _isGridView = true;

  @override
  void initState() {
    super.initState();
    context.read<PlacesBloc>().add(const LoadPlaces());
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<PlacesBloc>().add(const LoadMorePlaces());
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: BlocBuilder<PlacesBloc, PlacesState>(
        builder: (context, state) {
          return CustomScrollView(
            controller: _scrollController,
            slivers: [
              // ── App Bar ──────────────────────────────────────────────────
              _buildAppBar(context, l10n),

              // ── Banner ───────────────────────────────────────────────────
              const SliverToBoxAdapter(child: HomeBanner()),

              // ── Category filter ──────────────────────────────────────────
              if (state is PlacesLoaded)
                SliverToBoxAdapter(
                  child: CategoryFilter(
                    activeCategory: state.activeCategory,
                    onSelected: (cat) {
                      context.read<PlacesBloc>().add(ApplyFilter(
                            category: cat,
                            sort: state.activeSort,
                            minRating: state.activeMinRating,
                            minPrice: state.activeMinPrice,
                            maxPrice: state.activeMaxPrice,
                          ));
                    },
                  ),
                ),

              // ── Recommended ──────────────────────────────────────────────
              if (state is PlacesLoaded && state.recommended.isNotEmpty) ...[
                SliverToBoxAdapter(
                  child: SectionHeader(
                    title: l10n.recommended,
                    onSeeAll: () {},
                  ),
                ),
                SliverToBoxAdapter(
                  child: _RecommendedList(places: state.recommended),
                ),
              ],

              // ── Places heading ───────────────────────────────────────────
              if (state is PlacesLoaded)
                SliverToBoxAdapter(
                  child: SectionHeader(
                    title: state.hasActiveFilter
                        ? '${l10n.filter} (${state.filtered.length})'
                        : l10n.popular,
                    trailing: Row(
                      children: [
                        IconButton(
                          onPressed: () =>
                              setState(() => _isGridView = !_isGridView),
                          icon: Icon(
                            _isGridView
                                ? Icons.view_list_rounded
                                : Icons.grid_view_rounded,
                            color: AppColors.textSecondary,
                          ),
                        ),
                        if (state.hasActiveFilter)
                          TextButton(
                            onPressed: () => context
                                .read<PlacesBloc>()
                                .add(const ClearFilter()),
                            child: Text(l10n.clear,
                                style:
                                    const TextStyle(color: AppColors.error)),
                          ),
                      ],
                    ),
                  ),
                ),

              // ── Content ──────────────────────────────────────────────────
              if (state is PlacesLoading)
                _buildShimmerGrid()
              else if (state is PlacesError)
                SliverFillRemaining(child: _ErrorWidget(state.message))
              else if (state is PlacesLoaded) ...[
                if (state.filtered.isEmpty)
                  SliverFillRemaining(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text('😕', style: TextStyle(fontSize: 48)),
                          const SizedBox(height: 12),
                          Text(l10n.noResults,
                              style: Theme.of(context).textTheme.headlineMedium),
                        ],
                      ),
                    ),
                  )
                else if (_isGridView)
                  _buildGrid(state.filtered)
                else
                  _buildList(state.filtered),

                // Load more indicator
                if (state.isLoadingMore)
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(
                          child: CircularProgressIndicator(
                              color: AppColors.primary)),
                    ),
                  ),
              ],

              const SliverToBoxAdapter(child: SizedBox(height: 100)),
            ],
          );
        },
      ),
    );
  }

  Widget _buildAppBar(BuildContext context, AppLocalizations l10n) {
    return SliverAppBar(
      floating: true,
      snap: true,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      elevation: 0,
      titleSpacing: 16,
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'UzTravel 🌍',
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          Text(
            l10n.explore,
            style: Theme.of(context)
                .textTheme
                .bodyMedium
                ?.copyWith(color: AppColors.textSecondary),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.search_rounded, size: 26),
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SearchScreen()),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.tune_rounded, size: 24),
          onPressed: () => _showFilterSheet(context),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  void _showFilterSheet(BuildContext context) {
    final state = context.read<PlacesBloc>().state;
    if (state is! PlacesLoaded) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: context.read<PlacesBloc>(),
        child: FilterSheet(
          activeSort: state.activeSort,
          activeMinRating: state.activeMinRating,
          activeMinPrice: state.activeMinPrice,
          activeMaxPrice: state.activeMaxPrice,
          activeCategory: state.activeCategory,
        ),
      ),
    );
  }

  Widget _buildGrid(List<PlaceEntity> places) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (_, i) => PlaceCard(place: places[i]),
          childCount: places.length,
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.62,
        ),
      ),
    );
  }

  Widget _buildList(List<PlaceEntity> places) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (_, i) => PlaceCard(place: places[i], isGridView: false),
        childCount: places.length,
      ),
    );
  }

  Widget _buildShimmerGrid() {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate(
          (_, __) => const _ShimmerCard(),
          childCount: 6,
        ),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.62,
        ),
      ),
    );
  }
}

// ── Recommended horizontal list ───────────────────────────────────────────────
class _RecommendedList extends StatelessWidget {
  final List<PlaceEntity> places;
  const _RecommendedList({required this.places});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 240,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        scrollDirection: Axis.horizontal,
        itemCount: places.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (_, i) => SizedBox(
          width: 160,
          child: PlaceCard(place: places[i]),
        ),
      ),
    );
  }
}

// ── Shimmer Card ──────────────────────────────────────────────────────────────
class _ShimmerCard extends StatelessWidget {
  const _ShimmerCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.shimmerBase,
        borderRadius: BorderRadius.circular(16),
      ),
    );
  }
}

// ── Error Widget ──────────────────────────────────────────────────────────────
class _ErrorWidget extends StatelessWidget {
  final String message;
  const _ErrorWidget(this.message);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('⚠️', style: TextStyle(fontSize: 56)),
            const SizedBox(height: 16),
            Text(l10n.errorTitle,
                style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.textSecondary),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () =>
                  context.read<PlacesBloc>().add(const LoadPlaces()),
              icon: const Icon(Icons.refresh_rounded),
              label: Text(l10n.retry),
            ),
          ],
        ),
      ),
    );
  }
}

