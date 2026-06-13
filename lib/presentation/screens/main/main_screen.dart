import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uz_travel_app/core/l10n/app_localizations.dart';
import 'package:uz_travel_app/core/state/app_state.dart';
import 'package:uz_travel_app/core/theme/app_theme.dart';
import 'package:uz_travel_app/presentation/bloc/places/places_bloc.dart';
import 'package:uz_travel_app/presentation/screens/cart/cart_screen.dart';
import 'package:uz_travel_app/presentation/screens/favorites/favorites_screen.dart';
import 'package:uz_travel_app/presentation/screens/home/home_screen.dart';
import 'package:uz_travel_app/presentation/screens/profile/profile_screen.dart';
import 'package:uz_travel_app/presentation/screens/tours/tours_screen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _idx = 0;
  final _store = AppState();

  final _screens = const [
    HomeScreen(),
    ToursScreen(),
    FavoritesScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: IndexedStack(index: _idx, children: _screens),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06),
              blurRadius: 20, offset: const Offset(0, -4))],
        ),
        child: BottomNavigationBar(
          currentIndex: _idx,
          onTap: (i) => setState(() => _idx = i),
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home_outlined),
              activeIcon: const Icon(Icons.home_rounded),
              label: l10n.home,
            ),
            const BottomNavigationBarItem(
              icon: Icon(Icons.map_outlined),
              activeIcon: Icon(Icons.map_rounded),
              label: "Turlar",
            ),
            BottomNavigationBarItem(
              icon: BlocBuilder<PlacesBloc, PlacesState>(
                builder: (_, state) {
                  final count = state is PlacesLoaded ? state.favorites.length : 0;
                  return Badge(isLabelVisible: count > 0, label: Text('$count'),
                      backgroundColor: AppColors.primary,
                      child: const Icon(Icons.favorite_outline_rounded));
                },
              ),
              activeIcon: const Icon(Icons.favorite_rounded),
              label: l10n.favorites,
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.person_outline_rounded),
              activeIcon: const Icon(Icons.person_rounded),
              label: l10n.profile,
            ),
          ],
        ),
      ),
      floatingActionButton: StatefulBuilder(
        builder: (_, set) => FloatingActionButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()))
                .then((_) => set(() {}));
          },
          backgroundColor: AppColors.primary,
          child: Badge(
            isLabelVisible: _store.cartCount > 0,
            label: Text('${_store.cartCount}'),
            backgroundColor: AppColors.error,
            child: const Icon(Icons.shopping_cart_rounded, color: Colors.white),
          ),
        ),
      ),
    );
  }
}
