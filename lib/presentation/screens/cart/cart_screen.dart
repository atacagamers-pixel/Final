import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:uz_travel_app/core/state/app_state.dart';
import 'package:uz_travel_app/core/theme/app_theme.dart';
import 'package:uz_travel_app/presentation/screens/wallet/wallet_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _store = AppState();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          _store.cartItems.isEmpty
              ? "Savat 🛒"
              : "Savat 🛒  (${_store.cartCount} ta)",
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        actions: [
          if (_store.cartItems.isNotEmpty)
            TextButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                    title: const Text("Savatni tozalash?"),
                    content: const Text("Barcha mahsulotlar o'chiriladi."),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text("Bekor")),
                      ElevatedButton(
                        onPressed: () { _store.clearCart(); Navigator.pop(context); setState(() {}); },
                        style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
                        child: const Text("Tozalash"),
                      ),
                    ],
                  ),
                );
              },
              child: const Text("Tozalash", style: TextStyle(color: AppColors.error)),
            ),
        ],
      ),
      body: _store.cartItems.isEmpty ? _empty() : _body(context),
      bottomNavigationBar: _store.cartItems.isEmpty ? null : _bottomBar(context),
    );
  }

  Widget _empty() {
    return Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        const Text("🛒", style: TextStyle(fontSize: 80)),
        const SizedBox(height: 16),
        const Text("Savat bo'sh",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        const Text("Bosh sahifadan mahsulot qo'shing",
            style: TextStyle(color: AppColors.textSecondary)),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_rounded),
          label: const Text("Xarid qilishga qaytish"),
        ),
      ]),
    );
  }

  Widget _body(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      children: [
        // Items
        ..._store.cartItems.map((item) => _CartTile(
          item: item,
          onIncrease: () { _store.changeQty(item.id, 1); setState(() {}); },
          onDecrease: () { _store.changeQty(item.id, -1); setState(() {}); },
          onDelete: () {
            showDialog(
              context: context,
              builder: (_) => AlertDialog(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                title: const Text("O'chirish?"),
                content: Text("${item.title} savatdan o'chiriladi."),
                actions: [
                  TextButton(onPressed: () => Navigator.pop(context), child: const Text("Bekor")),
                  ElevatedButton(
                    onPressed: () { _store.removeFromCart(item.id); Navigator.pop(context); setState(() {}); },
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
                    child: const Text("O'chirish"),
                  ),
                ],
              ),
            );
          },
        )),
        const SizedBox(height: 16),
        // Summary card
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 10)],
          ),
          child: Column(children: [
            _SumRow("Mahsulotlar (${_store.cartItems.length} xil, ${_store.cartCount} ta)",
                "\$${_store.cartTotal.toStringAsFixed(2)}"),
            _SumRow("Yetkazib berish", "Bepul", green: true),
            _SumRow("Chegirma", "-\$0.00"),
            const Padding(padding: EdgeInsets.symmetric(vertical: 8), child: Divider()),
            _SumRow("Jami to'lov", "\$${_store.cartTotal.toStringAsFixed(2)}", bold: true),
          ]),
        ),
        const SizedBox(height: 100),
      ],
    );
  }

  Widget _bottomBar(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08),
            blurRadius: 20, offset: const Offset(0, -4))],
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        // Balance info
        if (_store.cards.isNotEmpty)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: _store.totalBalance >= _store.cartTotal
                  ? AppColors.success.withOpacity(0.1)
                  : AppColors.error.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(children: [
              Icon(Icons.credit_card_rounded,
                  color: _store.totalBalance >= _store.cartTotal
                      ? AppColors.success : AppColors.error,
                  size: 18),
              const SizedBox(width: 8),
              Text("Balans: \$${_store.totalBalance.toStringAsFixed(2)}",
                  style: TextStyle(fontWeight: FontWeight.w600,
                      color: _store.totalBalance >= _store.cartTotal
                          ? AppColors.success : AppColors.error)),
              const Spacer(),
              if (_store.totalBalance < _store.cartTotal)
                TextButton(
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const WalletScreen()))
                      .then((_) => setState(() {})),
                  child: const Text("To'ldirish →",
                      style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
                ),
            ]),
          ),
        Row(children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text("Jami", style: TextStyle(color: AppColors.textSecondary, fontSize: 12)),
            Text("\$${_store.cartTotal.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800,
                    color: AppColors.primary)),
          ]),
          const SizedBox(width: 16),
          Expanded(
            child: ElevatedButton.icon(
              onPressed: () => _checkout(context),
              style: ElevatedButton.styleFrom(minimumSize: const Size(0, 52)),
              icon: const Icon(Icons.payment_rounded),
              label: const Text("To'lash", style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            ),
          ),
        ]),
      ]),
    );
  }

  void _checkout(BuildContext context) {
    // No cards
    if (_store.cards.isEmpty) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text("Karta yo'q ❌"),
          content: const Text("To'lov qilish uchun avval karta qo'shing va balansni to'ldiring."),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Bekor")),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const WalletScreen()))
                    .then((_) => setState(() {}));
              },
              child: const Text("Hamyonga o'tish"),
            ),
          ],
        ),
      );
      return;
    }
    // Not enough balance
    if (_store.totalBalance < _store.cartTotal) {
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text("Balans yetarli emas ❌"),
          content: Column(mainAxisSize: MainAxisSize.min, children: [
            _SumRow("Kerakli summa", "\$${_store.cartTotal.toStringAsFixed(2)}"),
            _SumRow("Mavjud balans", "\$${_store.totalBalance.toStringAsFixed(2)}"),
            _SumRow("Yetishmaydi",
                "\$${(_store.cartTotal - _store.totalBalance).toStringAsFixed(2)}", red: true),
          ]),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Bekor")),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.push(context, MaterialPageRoute(builder: (_) => const WalletScreen()))
                    .then((_) => setState(() {}));
              },
              child: const Text("Balans to'ldirish"),
            ),
          ],
        ),
      );
      return;
    }

    // Confirm payment
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text("To'lovni tasdiqlash ✅", style: TextStyle(fontWeight: FontWeight.w700)),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          // Cart items summary
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: AppColors.surfaceVariant,
                borderRadius: BorderRadius.circular(12)),
            child: Column(
              children: _store.cartItems.map((item) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(children: [
                  Expanded(child: Text(item.title,
                      style: const TextStyle(fontSize: 13), maxLines: 1,
                      overflow: TextOverflow.ellipsis)),
                  Text(" x${item.qty}", style: const TextStyle(color: AppColors.textSecondary)),
                  const SizedBox(width: 8),
                  Text("\$${(item.price * item.qty).toStringAsFixed(2)}",
                      style: const TextStyle(fontWeight: FontWeight.w700)),
                ]),
              )).toList(),
            ),
          ),
          const SizedBox(height: 12),
          // Card info
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Color(_store.cards.first.colorValue).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Color(_store.cards.first.colorValue).withOpacity(0.3)),
            ),
            child: Row(children: [
              Icon(Icons.credit_card_rounded,
                  color: Color(_store.cards.first.colorValue)),
              const SizedBox(width: 8),
              Text(_store.cards.first.maskedNumber,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              const Spacer(),
              Text("\$${_store.cards.first.balance.toStringAsFixed(2)}",
                  style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.w700)),
            ]),
          ),
          const Padding(padding: EdgeInsets.symmetric(vertical: 10), child: Divider()),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text("Jami to'lov:",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
            Text("\$${_store.cartTotal.toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800,
                    color: AppColors.primary)),
          ]),
          const SizedBox(height: 4),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text("To'lovdan keyin:",
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
            Text("\$${(_store.totalBalance - _store.cartTotal).toStringAsFixed(2)}",
                style: const TextStyle(fontSize: 13, color: AppColors.success,
                    fontWeight: FontWeight.w600)),
          ]),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Bekor")),
          ElevatedButton(
            onPressed: () {
              final total = _store.cartTotal;
              final title = _store.cartItems.length == 1
                  ? _store.cartItems.first.title
                  : "${_store.cartItems.first.title} va ${_store.cartItems.length - 1} ta boshqa";
              _store.pay(total);
              _store.addOrder(Order(
                id: DateTime.now().millisecondsSinceEpoch.toString(),
                title: title,
                amount: total,
                date: DateTime.now(),
                status: "Tasdiqlangan",
                type: "shop",
              ));
              _store.clearCart();
              Navigator.pop(context);
              Navigator.pop(context); // close cart
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                content: Text("✅ To'lov muvaffaqiyatli! Buyurtmalaringizda ko'ring."),
                backgroundColor: AppColors.success,
                behavior: SnackBarBehavior.floating,
              ));
              setState(() {});
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
            child: const Text("Tasdiqlash va to'lash",
                style: TextStyle(fontWeight: FontWeight.w700)),
          ),
        ],
      ),
    );
  }
}

class _CartTile extends StatelessWidget {
  final CartItem item;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onDelete;
  const _CartTile({required this.item, required this.onIncrease,
      required this.onDecrease, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      key: Key(item.id),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_rounded, color: Colors.white, size: 28),
      ),
      onDismissed: (_) => onDelete(),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
        ),
        child: Row(children: [
          // Image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: SizedBox(width: 75, height: 75,
              child: CachedNetworkImage(
                imageUrl: item.image, fit: BoxFit.cover,
                errorWidget: (_, __, ___) => Container(
                    color: AppColors.surfaceVariant,
                    child: const Icon(Icons.image_not_supported_rounded,
                        color: AppColors.textHint)),
              )),
          ),
          const SizedBox(width: 12),
          // Info
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(item.title,
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                  maxLines: 2, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 3),
              Text(item.category,
                  style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
              const SizedBox(height: 6),
              Row(children: [
                Text("\$${item.price.toStringAsFixed(2)}",
                    style: const TextStyle(color: AppColors.primary,
                        fontWeight: FontWeight.w700, fontSize: 14)),
                if (item.qty > 1) ...[
                  const Text(" × ", style: TextStyle(color: AppColors.textSecondary)),
                  Text("${item.qty}",
                      style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
                  const Text(" = ", style: TextStyle(color: AppColors.textSecondary)),
                  Text("\$${(item.price * item.qty).toStringAsFixed(2)}",
                      style: const TextStyle(fontWeight: FontWeight.w800,
                          color: AppColors.primary, fontSize: 14)),
                ],
              ]),
            ]),
          ),
          // Controls
          Column(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            // Delete
            GestureDetector(
              onTap: onDelete,
              child: Container(
                width: 30, height: 30,
                decoration: BoxDecoration(
                  color: AppColors.error.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.delete_outline_rounded,
                    color: AppColors.error, size: 18),
              ),
            ),
            const SizedBox(height: 8),
            // Qty controls
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.divider),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                GestureDetector(
                  onTap: onDecrease,
                  child: Container(
                    width: 30, height: 30,
                    decoration: BoxDecoration(
                      color: item.qty <= 1 ? AppColors.divider : AppColors.surfaceVariant,
                      borderRadius: const BorderRadius.horizontal(left: Radius.circular(9)),
                    ),
                    child: Icon(Icons.remove_rounded, size: 16,
                        color: item.qty <= 1 ? AppColors.textHint : AppColors.textPrimary),
                  ),
                ),
                Container(
                  width: 32, height: 30,
                  alignment: Alignment.center,
                  child: Text("${item.qty}",
                      style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
                ),
                GestureDetector(
                  onTap: onIncrease,
                  child: Container(
                    width: 30, height: 30,
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: const BorderRadius.horizontal(right: Radius.circular(9)),
                    ),
                    child: const Icon(Icons.add_rounded, size: 16, color: Colors.white),
                  ),
                ),
              ]),
            ),
          ]),
        ]),
      ),
    );
  }
}

class _SumRow extends StatelessWidget {
  final String label, value;
  final bool bold, green, red;
  const _SumRow(this.label, this.value, {this.bold = false, this.green = false, this.red = false});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(label, style: TextStyle(
          fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
          fontSize: bold ? 15 : 13,
          color: bold ? AppColors.textPrimary : AppColors.textSecondary)),
      Text(value, style: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: bold ? 16 : 13,
          color: red ? AppColors.error : green ? AppColors.success : AppColors.primary)),
    ]),
  );
}
