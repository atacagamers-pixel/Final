import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:share_plus/share_plus.dart';
import 'package:uz_travel_app/core/l10n/app_localizations.dart';
import 'package:uz_travel_app/core/state/app_state.dart';
import 'package:uz_travel_app/core/theme/app_theme.dart';
import 'package:uz_travel_app/domain/entities/place_entity.dart';
import 'package:uz_travel_app/presentation/bloc/places/places_bloc.dart';
import 'package:uz_travel_app/presentation/screens/cart/cart_screen.dart';

class DetailScreen extends StatefulWidget {
  final PlaceEntity place;
  const DetailScreen({super.key, required this.place});
  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  int _currentImg = 0;
  final _pageCtrl = PageController();
  final _store = AppState();

  @override
  void initState() {
    super.initState();
    context.read<PlacesBloc>().markViewed(widget.place.id);
  }

  @override
  void dispose() {
    _pageCtrl.dispose();
    super.dispose();
  }

  bool get _inCart => _store.cartItems.any((c) => c.id == widget.place.id.toString());

  void _addToCart() {
    _store.addToCart(CartItem(
      id: widget.place.id.toString(),
      title: widget.place.title,
      price: widget.place.discountedPrice,
      image: widget.place.thumbnail,
      category: widget.place.category,
    ));
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Row(children: [
        const Icon(Icons.shopping_cart_rounded, color: Colors.white),
        const SizedBox(width: 8),
        Expanded(child: Text("${widget.place.title} savatga qo'shildi!")),
        TextButton(
          onPressed: () {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen()));
          },
          child: const Text("Ko'rish", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        ),
      ]),
      backgroundColor: AppColors.primary,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      duration: const Duration(seconds: 3),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final place = widget.place;
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            backgroundColor: Colors.transparent,
            leading: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: Container(margin: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.black.withOpacity(0.4), shape: BoxShape.circle),
                child: const Icon(Icons.arrow_back_rounded, color: Colors.white)),
            ),
            actions: [
              GestureDetector(
                onTap: () => Share.share('${place.title}\n${l10n.rating}: ${place.rating}\n\$${place.price}'),
                child: Container(margin: const EdgeInsets.all(8), padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.black.withOpacity(0.4), shape: BoxShape.circle),
                  child: const Icon(Icons.share_rounded, color: Colors.white, size: 20)),
              ),
              // Cart icon with badge
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen())),
                child: Container(margin: const EdgeInsets.all(8), padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(color: Colors.black.withOpacity(0.4), shape: BoxShape.circle),
                  child: Badge(
                    isLabelVisible: _store.cartCount > 0,
                    label: Text('${_store.cartCount}'),
                    backgroundColor: AppColors.error,
                    child: const Icon(Icons.shopping_cart_rounded, color: Colors.white, size: 20),
                  )),
              ),
              BlocBuilder<PlacesBloc, PlacesState>(
                builder: (ctx, state) {
                  final isFav = state is PlacesLoaded && state.favorites.any((f) => f.id == place.id);
                  return GestureDetector(
                    onTap: () => context.read<PlacesBloc>().add(ToggleFavorite(place)),
                    child: Container(margin: const EdgeInsets.all(8), padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.black.withOpacity(0.4), shape: BoxShape.circle),
                      child: Icon(isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                          color: isFav ? AppColors.error : Colors.white, size: 20)),
                  );
                },
              ),
              const SizedBox(width: 4),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                children: [
                  PageView.builder(
                    controller: _pageCtrl,
                    itemCount: place.images.length,
                    onPageChanged: (i) => setState(() => _currentImg = i),
                    itemBuilder: (_, i) => CachedNetworkImage(
                      imageUrl: place.images[i], fit: BoxFit.cover,
                      placeholder: (_, __) => Container(color: AppColors.shimmerBase),
                      errorWidget: (_, __, ___) => Container(color: AppColors.surfaceVariant,
                          child: const Icon(Icons.image_not_supported_rounded, size: 48, color: AppColors.textHint)),
                    ),
                  ),
                  if (place.images.length > 1)
                    Positioned(bottom: 16, left: 0, right: 0,
                      child: Row(mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(place.images.length, (i) => AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          width: i == _currentImg ? 20 : 6, height: 6,
                          decoration: BoxDecoration(
                            color: i == _currentImg ? Colors.white : Colors.white54,
                            borderRadius: BorderRadius.circular(3)),
                        )))),
                  Positioned(bottom: 0, left: 0, right: 0, height: 80,
                    child: Container(decoration: BoxDecoration(
                      gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter,
                          colors: [Colors.black.withOpacity(0.3), Colors.transparent])))),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8)),
                    child: Text('${place.categoryEmoji}  ${place.category}',
                        style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600, fontSize: 12)),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: place.isInStock ? AppColors.success.withOpacity(0.1) : AppColors.error.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8)),
                    child: Text(place.isInStock ? l10n.inStock : l10n.outOfStock,
                        style: TextStyle(color: place.isInStock ? AppColors.success : AppColors.error,
                            fontWeight: FontWeight.w600, fontSize: 12)),
                  ),
                ]),
                const SizedBox(height: 12),
                Text(place.title, style: Theme.of(context).textTheme.displayMedium),
                const SizedBox(height: 4),
                Text(place.brand, style: Theme.of(context).textTheme.bodyMedium),
                const SizedBox(height: 16),
                Row(children: [
                  RatingBarIndicator(
                    rating: place.rating,
                    itemBuilder: (_, __) => const Icon(Icons.star_rounded, color: AppColors.starColor),
                    itemCount: 5, itemSize: 20),
                  const SizedBox(width: 8),
                  Text(place.rating.toStringAsFixed(1),
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                  const SizedBox(width: 4),
                  Text('(${place.reviewCount} ${l10n.reviews})',
                      style: Theme.of(context).textTheme.bodyMedium),
                ]),
                const SizedBox(height: 20),
                Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                  Text('\$${place.discountedPrice.toStringAsFixed(2)}',
                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.primary)),
                  const SizedBox(width: 10),
                  if (place.hasDiscount) ...[
                    Text('\$${place.price.toStringAsFixed(2)}',
                        style: const TextStyle(fontSize: 16, color: AppColors.textSecondary,
                            decoration: TextDecoration.lineThrough)),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(color: AppColors.error, borderRadius: BorderRadius.circular(6)),
                      child: Text('-${place.discountPercentage.toInt()}%',
                          style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700))),
                  ],
                ]),
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 16),
                Text(l10n.description, style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: 8),
                Text(place.description,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6)),
                const SizedBox(height: 20),
                _infoTable(place, l10n, context),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _BottomBar(place: place, l10n: l10n,
          inCart: _inCart, onAddToCart: _addToCart, store: _store),
    );
  }

  Widget _infoTable(PlaceEntity place, AppLocalizations l10n, BuildContext context) {
    final rows = [
      [l10n.brand, place.brand],
      [l10n.category, place.category],
      ['${l10n.stock} soni', '${place.stock}'],
      ['SKU', place.sku],
    ];
    return Container(
      decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(12)),
      child: Column(
        children: rows.asMap().entries.map((e) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(border: e.key < rows.length - 1
              ? const Border(bottom: BorderSide(color: AppColors.divider)) : null),
          child: Row(children: [
            Text(e.value[0], style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
            const Spacer(),
            Text(e.value[1], style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
          ]),
        )).toList(),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final PlaceEntity place;
  final AppLocalizations l10n;
  final bool inCart;
  final VoidCallback onAddToCart;
  final AppState store;
  const _BottomBar({required this.place, required this.l10n,
      required this.inCart, required this.onAddToCart, required this.store});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20, 12, 20, MediaQuery.of(context).padding.bottom + 12),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 16, offset: const Offset(0, -4))],
      ),
      child: BlocBuilder<PlacesBloc, PlacesState>(
        builder: (context, state) {
          final isFav = state is PlacesLoaded && state.favorites.any((f) => f.id == place.id);
          return Row(children: [
            // Favorite
            GestureDetector(
              onTap: () => context.read<PlacesBloc>().add(ToggleFavorite(place)),
              child: Container(
                width: 52, height: 52,
                decoration: BoxDecoration(
                  color: isFav ? AppColors.error.withOpacity(0.1) : AppColors.surfaceVariant,
                  borderRadius: BorderRadius.circular(14)),
                child: Icon(isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    color: isFav ? AppColors.error : AppColors.textSecondary)),
            ),
            const SizedBox(width: 12),
            // Add to cart
            Expanded(
              child: ElevatedButton.icon(
                onPressed: place.isInStock ? onAddToCart : null,
                icon: Icon(inCart ? Icons.shopping_cart_rounded : Icons.add_shopping_cart_rounded),
                label: Text(inCart ? "Savatda bor ✓" : "Savatga qo'shish"),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(0, 52),
                  backgroundColor: inCart ? AppColors.success : AppColors.primary,
                ),
              ),
            ),
            const SizedBox(width: 8),
            // Buy now
            ElevatedButton(
              onPressed: place.isInStock ? () => _buyNow(context) : null,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(52, 52),
                backgroundColor: AppColors.secondary,
                padding: EdgeInsets.zero,
              ),
              child: const Icon(Icons.bolt_rounded),
            ),
          ]);
        },
      ),
    );
  }

  void _buyNow(BuildContext context) {
    if (store.cards.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text("❌ Avval karta qo'shing va to'ldiring!"),
        backgroundColor: AppColors.error, behavior: SnackBarBehavior.floating));
      return;
    }
    if (store.totalBalance < place.discountedPrice) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text("❌ Balans yetarli emas! Balans: \$${store.totalBalance.toStringAsFixed(2)}"),
        backgroundColor: AppColors.error, behavior: SnackBarBehavior.floating));
      return;
    }
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("Hozir sotib olish", style: TextStyle(fontWeight: FontWeight.w700)),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: CachedNetworkImage(imageUrl: place.thumbnail,
                height: 120, width: double.infinity, fit: BoxFit.cover,
                errorWidget: (_, __, ___) => Container(height: 120, color: AppColors.surfaceVariant)),
          ),
          const SizedBox(height: 12),
          Text(place.title, style: const TextStyle(fontWeight: FontWeight.w700), textAlign: TextAlign.center),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(10)),
            child: Column(children: [
              _Row2("Narx:", "\$${place.discountedPrice.toStringAsFixed(2)}"),
              _Row2("Balans:", "\$${store.totalBalance.toStringAsFixed(2)}"),
              const Divider(height: 16),
              _Row2("To'lovdan keyin:", "\$${(store.totalBalance - place.discountedPrice).toStringAsFixed(2)}", green: true),
            ]),
          ),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Bekor")),
          ElevatedButton(
            onPressed: () {
              store.pay(place.discountedPrice);
              store.addOrder(Order(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                title: place.title,
                amount: place.discountedPrice,
                date: DateTime.now(),
                status: "Tasdiqlangan",
                type: "shop",
              ));
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text("✅ Xarid muvaffaqiyatli! Buyurtmalaringizda ko'ring."),
                backgroundColor: AppColors.success, behavior: SnackBarBehavior.floating,
              ));
            },
            child: const Text("To'lash"),
          ),
        ],
      ),
    );
  }
}

class _Row2 extends StatelessWidget {
  final String label, value;
  final bool green;
  const _Row2(this.label, this.value, {this.green = false});
  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
      Text(value, style: TextStyle(fontWeight: FontWeight.w700,
          color: green ? AppColors.success : null, fontSize: 13)),
    ],
  );
}
