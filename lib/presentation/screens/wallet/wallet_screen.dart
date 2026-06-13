import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:uz_travel_app/core/state/app_state.dart';
import 'package:uz_travel_app/core/theme/app_theme.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});
  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  final _store = AppState();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text("Hamyon 💳", style: TextStyle(fontWeight: FontWeight.w700)),
        actions: [
          IconButton(
            icon: const Icon(Icons.add_card_rounded),
            onPressed: () => _showAddCard(context),
          ),
        ],
      ),
      body: _store.cards.isEmpty ? _empty(context) : _body(context),
    );
  }

  Widget _empty(BuildContext context) {
    return Center(
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        Container(width: 90, height: 90,
          decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), shape: BoxShape.circle),
          child: const Icon(Icons.credit_card_rounded, size: 48, color: AppColors.primary)),
        const SizedBox(height: 16),
        const Text("Kartalar yo'q", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        const Text("Karta qo'shing va to'ldiring", style: TextStyle(color: AppColors.textSecondary)),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () => _showAddCard(context),
          icon: const Icon(Icons.add_rounded),
          label: const Text("Karta qo'shish"),
        ),
      ]),
    );
  }

  Widget _body(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Balance card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [AppColors.primaryDark, AppColors.primary],
              begin: Alignment.topLeft, end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            const Text("Umumiy balans", style: TextStyle(color: Colors.white70, fontSize: 13)),
            const SizedBox(height: 6),
            Text("\$${_store.totalBalance.toStringAsFixed(2)}",
                style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800)),
            const SizedBox(height: 16),
            Row(children: [
              _QAction(Icons.add_rounded, "Depozit", () => _showDeposit(context)),
              const SizedBox(width: 12),
              _QAction(Icons.history_rounded, "Tarix", () {}),
              const SizedBox(width: 12),
              _QAction(Icons.shopping_bag_rounded, "Buyurtmalar", () {}),
            ]),
          ]),
        ),
        const SizedBox(height: 20),
        const Text("Kartalarim", style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        ..._store.cards.map((c) => _CardTile(
          card: c,
          onDeposit: () => _showDeposit(context, cardId: c.id),
        )),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () => _showAddCard(context),
          icon: const Icon(Icons.add_rounded),
          label: const Text("Yangi karta"),
          style: OutlinedButton.styleFrom(
            minimumSize: const Size(double.infinity, 48),
            side: const BorderSide(color: AppColors.primary),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        ),
        const SizedBox(height: 20),
        const Text("So'nggi operatsiyalar",
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        ..._txnWidgets(context),
        const SizedBox(height: 100),
      ],
    );
  }

  List<Widget> _txnWidgets(BuildContext context) {
    final txns = _store.orders.take(10).toList();
    if (txns.isEmpty) {
      return [Center(child: Padding(
        padding: const EdgeInsets.all(20),
        child: Text("Hali operatsiya yo'q",
            style: const TextStyle(color: AppColors.textSecondary)),
      ))];
    }
    return txns.map((o) => Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(children: [
        Container(width: 44, height: 44,
          decoration: BoxDecoration(color: AppColors.surfaceVariant, borderRadius: BorderRadius.circular(12)),
          child: Center(child: Text(o.type == 'tour' ? '✈️' : '🛍️',
              style: const TextStyle(fontSize: 22)))),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(o.title, style: const TextStyle(fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
          Text("${o.date.day}/${o.date.month}/${o.date.year}",
              style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
        ])),
        Text("-\$${o.amount.toStringAsFixed(0)}",
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: AppColors.error)),
      ]),
    )).toList();
  }

  void _showDeposit(BuildContext context, {String? cardId}) {
    final ctrl = TextEditingController();
    final amounts = [50.0, 100.0, 200.0, 500.0];
    double? selected;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
        builder: (ctx, set) => Container(
          padding: EdgeInsets.fromLTRB(20, 16, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
          decoration: BoxDecoration(
            color: Theme.of(context).scaffoldBackgroundColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(child: Container(width: 40, height: 4,
                decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(2)))),
            const SizedBox(height: 16),
            const Text("Balansni to'ldirish",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
            const SizedBox(height: 16),
            // Quick amounts
            Row(children: amounts.map((a) => Expanded(
              child: GestureDetector(
                onTap: () {
                  set(() { selected = a; ctrl.text = a.toInt().toString(); });
                },
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: selected == a ? AppColors.primary : AppColors.surfaceVariant,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text("\$${a.toInt()}",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w700,
                          color: selected == a ? Colors.white : AppColors.textPrimary)),
                ),
              ),
            )).toList()),
            const SizedBox(height: 12),
            TextField(
              controller: ctrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: "Boshqa miqdor kiriting",
                prefixText: "\$ ",
                prefixIcon: Icon(Icons.attach_money_rounded),
              ),
              onChanged: (_) => set(() => selected = null),
            ),
            const SizedBox(height: 16),
            // Select card
            if (_store.cards.length > 1) ...[
              const Text("Karta tanlang:", style: TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              ..._store.cards.map((c) => RadioListTile<String>(
                value: c.id,
                groupValue: cardId ?? _store.cards.first.id,
                onChanged: (v) => set(() {}),
                title: Text(c.maskedNumber),
                subtitle: Text("\$${c.balance.toStringAsFixed(2)}"),
              )),
            ],
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  final amount = double.tryParse(ctrl.text) ?? 0;
                  if (amount <= 0) return;
                  final cid = cardId ?? _store.cards.first.id;
                  _store.deposit(cid, amount);
                  Navigator.pop(ctx);
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: Text("✅ \$${amount.toStringAsFixed(0)} qo'shildi!"),
                    backgroundColor: AppColors.success,
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ));
                },
                style: ElevatedButton.styleFrom(minimumSize: const Size(0, 50)),
                child: const Text("To'ldirish"),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  void _showAddCard(BuildContext context) {
    final numCtrl = TextEditingController();
    final nameCtrl = TextEditingController();
    final expCtrl = TextEditingController();
    Color selectedColor = const Color(0xFF1A6B3C);
    final colors = [
      const Color(0xFF1A6B3C), const Color(0xFF1A237E),
      const Color(0xFF880E4F), const Color(0xFF4A148C),
      const Color(0xFF0D47A1), const Color(0xFF212121),
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => StatefulBuilder(
        builder: (ctx, set) {
          final raw = numCtrl.text.replaceAll(' ', '');
          final display = raw.isEmpty ? '**** **** **** ****'
              : raw.padRight(16, '*').replaceAllMapped(RegExp(r'.{4}'), (m) => '${m[0]} ').trim();

          return Container(
            padding: EdgeInsets.fromLTRB(20, 16, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
            decoration: BoxDecoration(
              color: Theme.of(context).scaffoldBackgroundColor,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
              Center(child: Container(width: 40, height: 4,
                  decoration: BoxDecoration(color: AppColors.divider, borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 12),
              const Text("Karta qo'shish", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              // Preview
              Container(
                height: 155,
                decoration: BoxDecoration(color: selectedColor, borderRadius: BorderRadius.circular(16)),
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    const Text("VISA", style: TextStyle(color: Colors.white, fontSize: 20,
                        fontWeight: FontWeight.w800, fontStyle: FontStyle.italic)),
                    Container(width: 34, height: 34,
                        decoration: const BoxDecoration(color: Colors.white24, shape: BoxShape.circle)),
                  ]),
                  const Spacer(),
                  Text(display, style: const TextStyle(color: Colors.white, fontSize: 15,
                      fontWeight: FontWeight.w600, letterSpacing: 2)),
                  const SizedBox(height: 8),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Text(nameCtrl.text.isEmpty ? 'KARTA EGASI' : nameCtrl.text.toUpperCase(),
                        style: const TextStyle(color: Colors.white70, fontSize: 12)),
                    Text(expCtrl.text.isEmpty ? 'MM/YY' : expCtrl.text,
                        style: const TextStyle(color: Colors.white70, fontSize: 12)),
                  ]),
                ]),
              ),
              const SizedBox(height: 10),
              // Colors
              Row(children: colors.map((c) => GestureDetector(
                onTap: () => set(() => selectedColor = c),
                child: Container(
                  margin: const EdgeInsets.only(right: 8),
                  width: 28, height: 28,
                  decoration: BoxDecoration(color: c, shape: BoxShape.circle,
                      border: selectedColor == c ? Border.all(color: AppColors.primary, width: 3) : null),
                ),
              )).toList()),
              const SizedBox(height: 10),
              TextField(
                controller: numCtrl,
                keyboardType: TextInputType.number,
                maxLength: 19,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, _CardFmt()],
                decoration: const InputDecoration(hintText: "Karta raqami",
                    prefixIcon: Icon(Icons.credit_card_rounded), counterText: ""),
                onChanged: (_) => set(() {}),
              ),
              const SizedBox(height: 8),
              Row(children: [
                Expanded(child: TextField(
                  controller: nameCtrl,
                  textCapitalization: TextCapitalization.characters,
                  decoration: const InputDecoration(hintText: "Egasi"),
                  onChanged: (_) => set(() {}),
                )),
                const SizedBox(width: 8),
                SizedBox(width: 90, child: TextField(
                  controller: expCtrl,
                  keyboardType: TextInputType.number,
                  maxLength: 5,
                  inputFormatters: [_ExpiryFmt()],
                  decoration: const InputDecoration(hintText: "MM/YY", counterText: ""),
                  onChanged: (_) => set(() {}),
                )),
              ]),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (numCtrl.text.length < 4) return;
                    _store.addCard(PaymentCard(
                      id: DateTime.now().millisecondsSinceEpoch.toString(),
                      number: numCtrl.text,
                      holder: nameCtrl.text.isEmpty ? 'KARTA EGASI' : nameCtrl.text,
                      expiry: expCtrl.text.isEmpty ? '12/28' : expCtrl.text,
                      type: 'VISA',
                      colorValue: selectedColor.value,
                      balance: 0,
                    ));
                    Navigator.pop(ctx);
                    setState(() {});
                  },
                  style: ElevatedButton.styleFrom(minimumSize: const Size(0, 48)),
                  child: const Text("Qo'shish"),
                ),
              ),
            ]),
          );
        },
      ),
    );
  }
}

class _CardTile extends StatelessWidget {
  final PaymentCard card;
  final VoidCallback onDeposit;
  const _CardTile({required this.card, required this.onDeposit});

  @override
  Widget build(BuildContext context) {
    final color = Color(card.colorValue);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [BoxShadow(color: color.withOpacity(0.35), blurRadius: 14, offset: const Offset(0, 5))],
      ),
      padding: const EdgeInsets.all(18),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          const Text("VISA", style: TextStyle(color: Colors.white, fontSize: 20,
              fontWeight: FontWeight.w800, fontStyle: FontStyle.italic)),
          GestureDetector(
            onTap: onDeposit,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(10)),
              child: Row(children: const [
                Icon(Icons.add_rounded, color: Colors.white, size: 16),
                SizedBox(width: 4),
                Text("To'ldirish", style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600)),
              ]),
            ),
          ),
        ]),
        const SizedBox(height: 12),
        Text(card.maskedNumber, style: const TextStyle(color: Colors.white, fontSize: 16,
            fontWeight: FontWeight.w600, letterSpacing: 2)),
        const SizedBox(height: 10),
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(card.holder.toUpperCase(), style: const TextStyle(color: Colors.white70, fontSize: 12)),
          Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
            const Text("Balans", style: TextStyle(color: Colors.white60, fontSize: 10)),
            Text("\$${card.balance.toStringAsFixed(2)}",
                style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w800)),
          ]),
        ]),
      ]),
    );
  }
}

class _QAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _QAction(this.icon, this.label, this.onTap);
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(children: [
        Container(width: 44, height: 44,
          decoration: BoxDecoration(color: Colors.white24, borderRadius: BorderRadius.circular(12)),
          child: Icon(icon, color: Colors.white, size: 22)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 11)),
      ]),
    );
  }
}

class _CardFmt extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue o, TextEditingValue n) {
    final t = n.text.replaceAll(' ', '');
    final buf = StringBuffer();
    for (int i = 0; i < t.length; i++) {
      if (i > 0 && i % 4 == 0) buf.write(' ');
      buf.write(t[i]);
    }
    final s = buf.toString();
    return n.copyWith(text: s, selection: TextSelection.collapsed(offset: s.length));
  }
}

class _ExpiryFmt extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue o, TextEditingValue n) {
    var t = n.text.replaceAll('/', '');
    if (t.length > 2) t = '${t.substring(0, 2)}/${t.substring(2)}';
    return n.copyWith(text: t, selection: TextSelection.collapsed(offset: t.length));
  }
}
