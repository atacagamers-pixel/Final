import 'package:flutter/material.dart';
import 'package:uz_travel_app/core/l10n/app_localizations.dart';
import 'package:uz_travel_app/core/state/app_state.dart';
import 'package:uz_travel_app/core/theme/app_theme.dart';
import 'package:uz_travel_app/presentation/screens/auth/auth_screen.dart';
import 'package:uz_travel_app/presentation/screens/wallet/wallet_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _store = AppState();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (!_store.isLoggedIn) return _GuestView(onLogin: () => setState(() {}));
    return _LoggedView(store: _store, l10n: l10n, onLogout: () => setState(() {}));
  }
}

class _GuestView extends StatelessWidget {
  final VoidCallback onLogin;
  const _GuestView({required this.onLogin});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Container(width: 100, height: 100,
              decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), shape: BoxShape.circle),
              child: const Icon(Icons.person_outline_rounded, size: 56, color: AppColors.primary)),
            const SizedBox(height: 20),
            const Text("Profilingiz", style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 8),
            const Text("Kirish yoki ro'yxatdan o'ting",
                textAlign: TextAlign.center,
                style: TextStyle(color: AppColors.textSecondary)),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () async {
                  await Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const AuthScreen()));
                  onLogin();
                },
                style: ElevatedButton.styleFrom(minimumSize: const Size(0, 52)),
                child: const Text("Kirish / Ro'yxatdan o'tish"),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _LoggedView extends StatelessWidget {
  final AppState store;
  final AppLocalizations l10n;
  final VoidCallback onLogout;
  const _LoggedView({required this.store, required this.l10n, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            automaticallyImplyLeading: false,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primaryDark, AppColors.primary],
                    begin: Alignment.topLeft, end: Alignment.bottomRight,
                  ),
                ),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const SizedBox(height: 40),
                  Container(width: 72, height: 72,
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2)),
                    child: const Icon(Icons.person_rounded, size: 44, color: Colors.white)),
                  const SizedBox(height: 10),
                  Text(store.name ?? "Foydalanuvchi",
                      style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
                  Text(store.email ?? "",
                      style: const TextStyle(color: Colors.white70, fontSize: 12)),
                ]),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                // Stats
                Row(children: [
                  _Stat("${store.orders.length}", "Buyurtmalar", Icons.airplane_ticket_rounded),
                  const SizedBox(width: 10),
                  _Stat("${store.cards.length}", "Kartalar", Icons.credit_card_rounded),
                  const SizedBox(width: 10),
                  _Stat("\$${store.totalBalance.toStringAsFixed(0)}", "Balans", Icons.account_balance_wallet_rounded),
                ]),
                const SizedBox(height: 20),
                _Section("Akkaunt"),
                _Tile(Icons.credit_card_rounded, "Hamyonim",
                    sub: "${store.cards.length} karta • \$${store.totalBalance.toStringAsFixed(2)}",
                    onTap: () => Navigator.push(context,
                        MaterialPageRoute(builder: (_) => const WalletScreen()))),
                _Tile(Icons.airplane_ticket_rounded, "Buyurtmalarim",
                    sub: "${store.orders.length} ta buyurtma", onTap: () {}),
                _Tile(Icons.favorite_rounded, "Sevimlilar", onTap: () {}),
                _Tile(Icons.notifications_rounded, "Bildirishnomalar", onTap: () {}),
                const SizedBox(height: 16),
                _Section("Sozlamalar"),
                _Tile(Icons.language_rounded, l10n.language, sub: "O'zbek", onTap: () {}),
                _Tile(Icons.security_rounded, "Xavfsizlik", onTap: () {}),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () { store.logout(); onLogout(); },
                    icon: const Icon(Icons.logout_rounded, color: AppColors.error),
                    label: const Text("Chiqish", style: TextStyle(color: AppColors.error)),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size(0, 50),
                      side: const BorderSide(color: AppColors.error),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(height: 100),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  final String value, label;
  final IconData icon;
  const _Stat(this.value, this.label, this.icon);
  @override
  Widget build(BuildContext context) {
    return Expanded(child: Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8)],
      ),
      child: Column(children: [
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
        Text(label, style: const TextStyle(fontSize: 10, color: AppColors.textSecondary), textAlign: TextAlign.center),
      ]),
    ));
  }
}

class _Section extends StatelessWidget {
  final String title;
  const _Section(this.title);
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 8, top: 4),
    child: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: AppColors.textSecondary)),
  );
}

class _Tile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? sub;
  final VoidCallback? onTap;
  const _Tile(this.icon, this.title, {this.sub, this.onTap});
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 8),
    decoration: BoxDecoration(
      color: Theme.of(context).cardTheme.color,
      borderRadius: BorderRadius.circular(12),
      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 8)],
    ),
    child: ListTile(
      leading: Container(width: 36, height: 36,
        decoration: BoxDecoration(color: AppColors.primary.withOpacity(0.1), borderRadius: BorderRadius.circular(10)),
        child: Icon(icon, color: AppColors.primary, size: 20)),
      title: Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
      subtitle: sub != null ? Text(sub!, style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)) : null,
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textSecondary),
      onTap: onTap,
    ),
  );
}
