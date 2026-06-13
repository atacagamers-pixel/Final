import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../bloc/places/places_bloc.dart';
import '../../../../domain/usecases/place_usecases.dart';

class FilterSheet extends StatefulWidget {
  final SortOption activeSort;
  final double? activeMinRating;
  final double? activeMinPrice;
  final double? activeMaxPrice;
  final String? activeCategory;

  const FilterSheet({
    super.key,
    required this.activeSort,
    this.activeMinRating,
    this.activeMinPrice,
    this.activeMaxPrice,
    this.activeCategory,
  });

  @override
  State<FilterSheet> createState() => _FilterSheetState();
}

class _FilterSheetState extends State<FilterSheet> {
  late SortOption _sort;
  late double _minRating;
  late RangeValues _priceRange;

  @override
  void initState() {
    super.initState();
    _sort = widget.activeSort;
    _minRating = widget.activeMinRating ?? 0;
    _priceRange = RangeValues(
      widget.activeMinPrice ?? 0,
      widget.activeMaxPrice ?? 2000,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Handle
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: AppColors.divider,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 20),

          Text(l10n.filter, style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: 20),

          // Sort
          Text(l10n.sort, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              _SortChip(
                label: l10n.sortByRating,
                value: SortOption.ratingDesc,
                selected: _sort,
                onTap: (v) => setState(() => _sort = v),
              ),
              _SortChip(
                label: l10n.sortByPriceAsc,
                value: SortOption.priceAsc,
                selected: _sort,
                onTap: (v) => setState(() => _sort = v),
              ),
              _SortChip(
                label: l10n.sortByPriceDesc,
                value: SortOption.priceDesc,
                selected: _sort,
                onTap: (v) => setState(() => _sort = v),
              ),
              _SortChip(
                label: l10n.sortByName,
                value: SortOption.nameAsc,
                selected: _sort,
                onTap: (v) => setState(() => _sort = v),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Rating filter
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.minRating,
                  style: Theme.of(context).textTheme.titleLarge),
              Text(
                _minRating == 0
                    ? l10n.all
                    : '${_minRating.toStringAsFixed(1)}+',
                style: TextStyle(
                    color: AppColors.primary, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          Slider(
            value: _minRating,
            min: 0,
            max: 5,
            divisions: 10,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _minRating = v),
          ),
          const SizedBox(height: 8),

          // Price filter
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.price, style: Theme.of(context).textTheme.titleLarge),
              Text(
                '\$${_priceRange.start.toInt()} — \$${_priceRange.end.toInt()}',
                style: TextStyle(
                    color: AppColors.primary, fontWeight: FontWeight.w700),
              ),
            ],
          ),
          RangeSlider(
            values: _priceRange,
            min: 0,
            max: 2000,
            divisions: 40,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _priceRange = v),
          ),
          const SizedBox(height: 24),

          // Buttons
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    context.read<PlacesBloc>().add(const ClearFilter());
                    Navigator.pop(context);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    side: const BorderSide(color: AppColors.divider),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  child: Text(l10n.clear),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: () {
                    context.read<PlacesBloc>().add(ApplyFilter(
                          category: widget.activeCategory,
                          sort: _sort,
                          minRating: _minRating > 0 ? _minRating : null,
                          minPrice: _priceRange.start > 0
                              ? _priceRange.start
                              : null,
                          maxPrice: _priceRange.end < 2000
                              ? _priceRange.end
                              : null,
                        ));
                    Navigator.pop(context);
                  },
                  child: Text(l10n.apply),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SortChip extends StatelessWidget {
  final String label;
  final SortOption value;
  final SortOption selected;
  final ValueChanged<SortOption> onTap;

  const _SortChip({
    required this.label,
    required this.value,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = value == selected;
    return GestureDetector(
      onTap: () => onTap(value),
      child: Chip(
        label: Text(label),
        backgroundColor: isSelected ? AppColors.primary : AppColors.surfaceVariant,
        labelStyle: TextStyle(
          color: isSelected ? Colors.white : AppColors.textPrimary,
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }
}

