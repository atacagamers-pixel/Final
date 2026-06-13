import 'package:flutter/material.dart';
import 'package:uz_travel_app/core/theme/app_theme.dart';
import 'package:uz_travel_app/presentation/screens/tours/tours_screen.dart';

class TourDetailScreen extends StatefulWidget {
  final TourPackage tour;
  const TourDetailScreen({super.key, required this.tour});
  @override
  State<TourDetailScreen> createState() => _TourDetailScreenState();
}

class _TourDetailScreenState extends State<TourDetailScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedPeople = 1;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  double get totalPrice => widget.tour.price * _selectedPeople;

  @override
  Widget build(BuildContext context) {
    final tour = widget.tour;
    return Scaffold(
      body: NestedScrollView(
        headerSliverBuilder: (_, __) => [
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text("${tour.flag} ${tour.country}",
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700)),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.network(tour.image, fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(color: AppColors.surfaceVariant)),
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter, end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black.withOpacity(0.4)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        const Icon(Icons.location_on_rounded, color: AppColors.primary, size: 16),
                        const SizedBox(width: 4),
                        Expanded(child: Text(tour.location,
                            style: const TextStyle(color: AppColors.primary,
                                fontWeight: FontWeight.w600, fontSize: 13))),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: AppColors.secondary.withOpacity(0.15),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(tour.category,
                              style: const TextStyle(color: AppColors.secondary,
                                  fontWeight: FontWeight.w700, fontSize: 12)),
                        ),
                      ]),
                      const SizedBox(height: 8),
                      Text(tour.title,
                          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                      const SizedBox(height: 12),
                      Row(children: [
                        _StatBadge(Icons.calendar_today_rounded, "${tour.days} kun"),
                        const SizedBox(width: 8),
                        _StatBadge(Icons.hotel_rounded, "${tour.nights} tun"),
                        const SizedBox(width: 8),
                        _StatBadge(Icons.terrain_rounded, tour.difficulty),
                        const Spacer(),
                        Row(children: [
                          const Icon(Icons.star_rounded, size: 16, color: AppColors.starColor),
                          const SizedBox(width: 4),
                          Text(tour.rating.toStringAsFixed(1),
                              style: const TextStyle(fontWeight: FontWeight.w700)),
                          Text(" (${tour.reviewCount})",
                              style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                        ]),
                      ]),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
                TabBar(
                  controller: _tabController,
                  labelColor: AppColors.primary,
                  unselectedLabelColor: AppColors.textSecondary,
                  indicatorColor: AppColors.primary,
                  indicatorSize: TabBarIndicatorSize.tab,
                  tabs: const [
                    Tab(text: "Tavsif"),
                    Tab(text: "Dastur"),
                    Tab(text: "Sharhlar"),
                  ],
                ),
              ],
            ),
          ),
        ],
        body: TabBarView(
          controller: _tabController,
          children: [
            _DescriptionTab(tour: tour),
            _ScheduleTab(tour: tour),
            _ReviewsTab(tour: tour),
          ],
        ),
      ),
      bottomNavigationBar: _BottomBooking(
        tour: tour,
        selectedPeople: _selectedPeople,
        totalPrice: totalPrice,
        onPeopleChanged: (v) => setState(() => _selectedPeople = v),
      ),
    );
  }
}

// ── Description Tab ──────────────────────────────────────────────────────────
class _DescriptionTab extends StatelessWidget {
  final TourPackage tour;
  const _DescriptionTab({required this.tour});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _SectionTitle("Tur haqida"),
          Text(tour.description,
              style: const TextStyle(fontSize: 15, height: 1.7, color: AppColors.textSecondary)),
          const SizedBox(height: 20),
          _SectionTitle("Narxga kiradi ✅"),
          ...tour.includes.map((inc) => _CheckItem(inc, true)),
          const SizedBox(height: 16),
          _SectionTitle("Narxga kirmaydi ❌"),
          ...["Viza xarajatlari", "Shaxsiy xarajatlar", "Sug'urta",
              "Qo'shimcha ekskursiyalar"].map((inc) => _CheckItem(inc, false)),
          const SizedBox(height: 16),
          _SectionTitle("Muhim ma'lumot"),
          _InfoRow(Icons.people_rounded, "Guruh hajmi", "2–15 kishi"),
          _InfoRow(Icons.language_rounded, "Til", "O'zbek, Rus, Ingliz"),
          _InfoRow(Icons.card_travel_rounded, "Chegirmalar", "Bolalar 50%, 60+ 20%"),
          _InfoRow(Icons.cancel_rounded, "Bekor qilish", "7 kun oldin bepul"),
          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

// ── Schedule Tab ─────────────────────────────────────────────────────────────
class _ScheduleTab extends StatelessWidget {
  final TourPackage tour;
  const _ScheduleTab({required this.tour});

  List<Map<String, String>> get schedule {
    final days = <Map<String, String>>[];
    for (int i = 1; i <= tour.days; i++) {
      days.add({
        "day": "$i-kun",
        "title": _dayTitle(i, tour.country),
        "desc": _dayDesc(i, tour.country),
      });
    }
    return days;
  }

  String _dayTitle(int day, String country) {
    final titles = {
      1: "Kelish va joylashish",
      2: "Asosiy diqqatga sazovor joylar",
      3: "Mahalliy madaniyat va bozor",
      4: "Tabiat va sayohat",
      5: "Muzeylar va tarix",
      6: "Erkin vaqt va xarid",
      7: "Ketish",
      8: "Qo'shimcha ekskursiya",
      9: "Yakuniy ziyorat",
      10: "Xayrlashuv va uchish",
    };
    return titles[day] ?? "${day}-kun sayohati";
  }

  String _dayDesc(int day, String country) {
    final descs = {
      1: "Aeroportdan kutib olish, mehmonxonaga joylashish, kechki ovqat va tanishuv.",
      2: "Ertalab asosiy diqqatga sazovor joylarni ko'rish, gid bilan ekskursiya.",
      3: "Mahalliy bozor, milliy taomlar tatib ko'rish, hunarmandchilik.",
      4: "Atrofdagi tabiat yoki dengiz bo'yida dam olish.",
      5: "Tarix va madaniyat muzeylariga tashrif, foto sessiya.",
      6: "Erkin vaqt, xarid qilish, sevimli joylarga qayta borish.",
      7: "Nonushta, mehmonxonadan chiqish, aeroportga transfer.",
      8: "Qo'shimcha maxsus ekskursiya — guruh tanlovi.",
      9: "Oxirgi sayrlar va suvenirlar.",
      10: "Ertalabki nonushta, xayrlashuv ziyofati va uchish.",
    };
    return descs[day] ?? "Davom etuvchi sayohat dasturi.";
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: schedule.length + 1,
      itemBuilder: (_, i) {
        if (i == schedule.length) return const SizedBox(height: 100);
        final day = schedule[i];
        final isLast = i == schedule.length - 1;
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(children: [
                Container(
                  width: 36, height: 36,
                  decoration: const BoxDecoration(color: AppColors.primary, shape: BoxShape.circle),
                  child: Center(child: Text("${i + 1}",
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700))),
                ),
                if (!isLast)
                  Expanded(child: Container(width: 2, color: AppColors.divider)),
              ]),
              const SizedBox(width: 12),
              Expanded(
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardTheme.color,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04),
                        blurRadius: 8, offset: const Offset(0, 2))],
                  ),
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(day["day"]!,
                        style: const TextStyle(color: AppColors.primary,
                            fontSize: 12, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 4),
                    Text(day["title"]!,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 6),
                    Text(day["desc"]!,
                        style: const TextStyle(fontSize: 13, color: AppColors.textSecondary, height: 1.5)),
                  ]),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ── Reviews Tab ──────────────────────────────────────────────────────────────
class _ReviewsTab extends StatelessWidget {
  final TourPackage tour;
  const _ReviewsTab({required this.tour});

  @override
  Widget build(BuildContext context) {
    final reviews = [
      {"name": "Aziz T.", "rating": "5.0", "date": "2025-03", "text": "Ajoyib tur! Hamma narsa rejalashtirilganidek bo'ldi. Gidimiz juda professional edi. Albatta qayta boraman!"},
      {"name": "Malika R.", "rating": "4.8", "date": "2025-02", "text": "Mehmonxona zo'r, ovqatlar mazali. Faqat bir kun yomg'ir yog'di, lekin bu tabiat."},
      {"name": "Jasur K.", "rating": "5.0", "date": "2025-01", "text": "Hayotimdagi eng yaxshi sayohat! Narxi ham adolatli. Do'stlarimga tavsiya qilaman."},
      {"name": "Nilufar S.", "rating": "4.5", "date": "2024-12", "text": "Juda yaxshi tashkil qilingan. Transfer o'z vaqtida, ekskursiyalar qiziqarli."},
      {"name": "Bobur M.", "rating": "4.9", "date": "2024-11", "text": "Bolalarimiz bilan bordik — barchasi xursand. Bolalar uchun ham qiziqarli dastur bor edi."},
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Rating summary
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.05),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              Column(children: [
                Text(tour.rating.toStringAsFixed(1),
                    style: const TextStyle(fontSize: 48, fontWeight: FontWeight.w800, color: AppColors.primary)),
                const Text("dan 5.0", style: TextStyle(color: AppColors.textSecondary)),
              ]),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  children: [5, 4, 3, 2, 1].map((star) {
                    final width = star == 5 ? 0.7 : star == 4 ? 0.2 : star == 3 ? 0.07 : 0.02;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Row(children: [
                        Text("$star", style: const TextStyle(fontSize: 12, color: AppColors.textSecondary)),
                        const SizedBox(width: 4),
                        const Icon(Icons.star_rounded, size: 12, color: AppColors.starColor),
                        const SizedBox(width: 6),
                        Expanded(
                          child: LinearProgressIndicator(
                            value: width,
                            backgroundColor: AppColors.divider,
                            valueColor: const AlwaysStoppedAnimation(AppColors.starColor),
                            minHeight: 6,
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                      ]),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        ...reviews.map((r) => Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Theme.of(context).cardTheme.color,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04),
                blurRadius: 8, offset: const Offset(0, 2))],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              CircleAvatar(
                backgroundColor: AppColors.primary,
                radius: 18,
                child: Text(r["name"]![0],
                    style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
              ),
              const SizedBox(width: 10),
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(r["name"]!, style: const TextStyle(fontWeight: FontWeight.w700)),
                Text(r["date"]!, style: const TextStyle(fontSize: 11, color: AppColors.textSecondary)),
              ]),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(color: AppColors.starColor.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(8)),
                child: Row(children: [
                  const Icon(Icons.star_rounded, size: 14, color: AppColors.starColor),
                  const SizedBox(width: 3),
                  Text(r["rating"]!, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
                ]),
              ),
            ]),
            const SizedBox(height: 10),
            Text(r["text"]!, style: const TextStyle(fontSize: 13, height: 1.5, color: AppColors.textSecondary)),
          ]),
        )),
        const SizedBox(height: 100),
      ],
    );
  }
}

// ── Bottom Booking Bar ────────────────────────────────────────────────────────
class _BottomBooking extends StatelessWidget {
  final TourPackage tour;
  final int selectedPeople;
  final double totalPrice;
  final ValueChanged<int> onPeopleChanged;
  const _BottomBooking({
    required this.tour, required this.selectedPeople,
    required this.totalPrice, required this.onPeopleChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 20, offset: const Offset(0, -4))],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // People selector
          Row(children: [
            const Text("Kishilar soni:", style: TextStyle(fontWeight: FontWeight.w600)),
            const Spacer(),
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: AppColors.divider),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(children: [
                IconButton(
                  icon: const Icon(Icons.remove_rounded),
                  onPressed: selectedPeople > 1 ? () => onPeopleChanged(selectedPeople - 1) : null,
                  iconSize: 20,
                ),
                Text("$selectedPeople",
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                IconButton(
                  icon: const Icon(Icons.add_rounded),
                  onPressed: selectedPeople < 10 ? () => onPeopleChanged(selectedPeople + 1) : null,
                  iconSize: 20,
                ),
              ]),
            ),
          ]),
          const SizedBox(height: 8),
          Row(children: [
            Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text("Jami ($selectedPeople kishi)",
                  style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
              Text("\$${totalPrice.toInt()}",
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: AppColors.primary)),
            ]),
            const SizedBox(width: 16),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () => _showBooking(context),
                style: ElevatedButton.styleFrom(minimumSize: const Size(0, 50)),
                icon: const Icon(Icons.airplane_ticket_rounded),
                label: const Text("Buyurtma berish"),
              ),
            ),
          ]),
        ],
      ),
    );
  }

  void _showBooking(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(children: [
          Text(tour.flag, style: const TextStyle(fontSize: 24)),
          const SizedBox(width: 8),
          const Text("Buyurtma", style: TextStyle(fontWeight: FontWeight.w700)),
        ]),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          _BookRow("Tur:", tour.title),
          _BookRow("Muddat:", "${tour.days} kun / ${tour.nights} tun"),
          _BookRow("Kishilar:", "$selectedPeople kishi"),
          const Divider(),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            const Text("Jami:", style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16)),
            Text("\$${totalPrice.toInt()}",
                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800, fontSize: 20)),
          ]),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Bekor")),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text("✅ Buyurtma qabul qilindi! \$${totalPrice.toInt()} to'lov kerak."),
                  backgroundColor: AppColors.success,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  duration: const Duration(seconds: 3),
                ),
              );
            },
            child: const Text("Tasdiqlash"),
          ),
        ],
      ),
    );
  }
}

class _BookRow extends StatelessWidget {
  final String label;
  final String value;
  const _BookRow(this.label, this.value);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(label, style: const TextStyle(color: AppColors.textSecondary)),
        Expanded(child: Text(value, textAlign: TextAlign.right,
            style: const TextStyle(fontWeight: FontWeight.w600))),
      ]),
    );
  }
}

// ── Helpers ──────────────────────────────────────────────────────────────────
class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle(this.title);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
    );
  }
}

class _CheckItem extends StatelessWidget {
  final String text;
  final bool included;
  const _CheckItem(this.text, this.included);
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(children: [
        Container(
          width: 22, height: 22,
          decoration: BoxDecoration(
            color: (included ? AppColors.success : AppColors.error).withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(
            included ? Icons.check_rounded : Icons.close_rounded,
            color: included ? AppColors.success : AppColors.error, size: 14,
          ),
        ),
        const SizedBox(width: 10),
        Text(text, style: const TextStyle(fontSize: 14)),
      ]),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow(this.icon, this.label, this.value);
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(children: [
        Icon(icon, size: 18, color: AppColors.primary),
        const SizedBox(width: 10),
        Text(label, style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
        const Spacer(),
        Text(value, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
      ]),
    );
  }
}

class _StatBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  const _StatBadge(this.icon, this.label);
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 14, color: AppColors.primary),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w600)),
      ]),
    );
  }
}
