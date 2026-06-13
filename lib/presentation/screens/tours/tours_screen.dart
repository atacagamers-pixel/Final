import 'package:flutter/material.dart';
import 'package:uz_travel_app/core/theme/app_theme.dart';
import 'package:uz_travel_app/presentation/screens/tours/tour_detail_screen.dart';

class TourPackage {
  final String id;
  final String title;
  final String description;
  final String location;
  final String country;
  final String flag;
  final double price;
  final int days;
  final int nights;
  final String image;
  final double rating;
  final int reviewCount;
  final List<String> includes;
  final String difficulty;
  final String category;

  const TourPackage({
    required this.id, required this.title, required this.description,
    required this.location, required this.country, required this.flag,
    required this.price, required this.days, required this.nights,
    required this.image, required this.rating, required this.reviewCount,
    required this.includes, required this.difficulty, required this.category,
  });
}

final List<TourPackage> tourPackages = [
  TourPackage(
    id: '1', title: "Turkiya — Istanbul & Kapadokiya",
    description: "Ikki qit'a chegarasida joylashgan Istanbul va parilarning uyasi Kapadokiyani kashf eting. Havo sharida uchish, Bosfor bo'ylab kema safari.",
    location: "Istanbul • Kapadokiya", country: "Turkiya", flag: "🇹🇷",
    price: 890, days: 7, nights: 6,
    image: "https://images.unsplash.com/photo-1524231757912-21f4fe3a7200?w=400",
    rating: 4.9, reviewCount: 342,
    includes: ["Mehmonxona", "Aviabilet", "Transfer", "Gid", "Nonushta"],
    difficulty: "Oson", category: "Klassik",
  ),
  TourPackage(
    id: '2', title: "Dubay — Luxe Safari",
    description: "BAA ning eng zamonaviy shahri Dubayda Burj Khalifa, Desert Safari, Dubai Mall va yana ko'p joylarda ajoyib dam oling.",
    location: "Dubay, Abu Dhabi", country: "BAA", flag: "🇦🇪",
    price: 1200, days: 5, nights: 4,
    image: "https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=400",
    rating: 4.8, reviewCount: 189,
    includes: ["5* Mehmonxona", "Aviabilet", "Transfer", "Desert Safari"],
    difficulty: "Oson", category: "Luxury",
  ),
  TourPackage(
    id: '3', title: "Tailand — Phuket & Bangkok",
    description: "Tropik jannat Phuket plyajlari, Bangkok ning qadimiy ibodatxonalari va mazali tailand oshxonasini tatib ko'ring.",
    location: "Bangkok • Phuket", country: "Tailand", flag: "🇹🇭",
    price: 1050, days: 8, nights: 7,
    image: "https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400",
    rating: 4.7, reviewCount: 267,
    includes: ["Mehmonxona", "Aviabilet", "Transfer", "Ekskursiyalar"],
    difficulty: "Oson", category: "Plyaj",
  ),
  TourPackage(
    id: '4', title: "Misr — Qohira & Sharm el-Sheikh",
    description: "Faravonlar piramidasi, Sfinks va Nil daryosi bo'ylab sayohat. Qizil dengizda snoveling va g'avvoslik.",
    location: "Qohira • Sharm el-Sheikh", country: "Misr", flag: "🇪🇬",
    price: 780, days: 7, nights: 6,
    image: "https://images.unsplash.com/photo-1539768942893-daf53e448371?w=400",
    rating: 4.6, reviewCount: 198,
    includes: ["Mehmonxona", "Aviabilet", "Transfer", "Gid"],
    difficulty: "Oson", category: "Tarix",
  ),
  TourPackage(
    id: '5', title: "Italiya — Rim, Florensiya, Venetsiya",
    description: "Italiyaning uchta durdonasi: abadiy shahar Rim, Renessans poytaxti Florensiya va suv ustidagi shahar Venetsiya.",
    location: "Rim • Florensiya • Venetsiya", country: "Italiya", flag: "🇮🇹",
    price: 1650, days: 10, nights: 9,
    image: "https://images.unsplash.com/photo-1523906834658-6e24ef2386f9?w=400",
    rating: 4.9, reviewCount: 421,
    includes: ["Mehmonxona", "Aviabilet", "Transfer", "Gid", "Muzeylar"],
    difficulty: "O'rtacha", category: "Madaniyat",
  ),
  TourPackage(
    id: '6', title: "Maldiv — Baliq Uyida Dam Olish",
    description: "Hind okeanidagi jannat orollarida suv ostidagi bungaloda yashang. Kristal toza suv, oq qum plyajlar.",
    location: "Male Atoll", country: "Maldiv", flag: "🇲🇻",
    price: 2800, days: 7, nights: 6,
    image: "https://images.unsplash.com/photo-1514282401047-d79a71a590e8?w=400",
    rating: 5.0, reviewCount: 156,
    includes: ["5* Overwater Villa", "Aviabilet", "Diving", "All-inclusive"],
    difficulty: "Oson", category: "Luxury",
  ),
  TourPackage(
    id: '7', title: "Ispaniya — Barselona & Madrid",
    description: "Gaudining me'moriy mo'jizalari, flamenco raqsi, tapas va Real Madrid stadionida qo'zg'olonli atmosfera.",
    location: "Barselona • Madrid", country: "Ispaniya", flag: "🇪🇸",
    price: 1380, days: 8, nights: 7,
    image: "https://images.unsplash.com/photo-1539037116277-4db20889f2d4?w=400",
    rating: 4.8, reviewCount: 289,
    includes: ["Mehmonxona", "Aviabilet", "Transfer", "Ekskursiyalar"],
    difficulty: "Oson", category: "Madaniyat",
  ),
  TourPackage(
    id: '8', title: "Gretsiya — Santorini & Afina",
    description: "Ko'k gumbazli cherkovlar, oq devorli uylar va Egey dengizining binafsha rang quyoshi. Afina akropoli.",
    location: "Santorini • Afina", country: "Gretsiya", flag: "🇬🇷",
    price: 1100, days: 6, nights: 5,
    image: "https://images.unsplash.com/photo-1533105079780-92b9be482077?w=400",
    rating: 4.9, reviewCount: 334,
    includes: ["Mehmonxona", "Aviabilet", "Transfer", "Gid"],
    difficulty: "Oson", category: "Plyaj",
  ),
  TourPackage(
    id: '9', title: "Yaponiya — Tokyo & Kyoto Sakura",
    description: "Sakura mavsumida Yaponiyani kashf eting: zamonaviy Tokyo va qadimiy Kyotoning ibodatxonalari, geyshalari.",
    location: "Tokyo • Kyoto • Osaka", country: "Yaponiya", flag: "🇯🇵",
    price: 2100, days: 10, nights: 9,
    image: "https://images.unsplash.com/photo-1540959733332-eab4deabeeaf?w=400",
    rating: 4.9, reviewCount: 178,
    includes: ["Mehmonxona", "Aviabilet", "JR Pass", "Gid"],
    difficulty: "O'rtacha", category: "Madaniyat",
  ),
  TourPackage(
    id: '10', title: "Fransiya — Parij Romantik Tur",
    description: "Muhabbat shahri Parijda Eyfel minorasi, Luvr muzeyi, Monmarte va champagne degustatsiyasi.",
    location: "Parij • Nitsssa", country: "Fransiya", flag: "🇫🇷",
    price: 1750, days: 7, nights: 6,
    image: "https://images.unsplash.com/photo-1502602898657-3e91760cbb34?w=400",
    rating: 4.8, reviewCount: 456,
    includes: ["Mehmonxona", "Aviabilet", "Transfer", "Muzeylar"],
    difficulty: "Oson", category: "Romantik",
  ),
];

class ToursScreen extends StatefulWidget {
  const ToursScreen({super.key});
  @override
  State<ToursScreen> createState() => _ToursScreenState();
}

class _ToursScreenState extends State<ToursScreen> {
  String _selectedCategory = 'Barchasi';
  final _categories = ['Barchasi', 'Klassik', 'Luxury', 'Plyaj', 'Madaniyat', 'Romantik', 'Tarix'];

  List<TourPackage> get filtered {
    if (_selectedCategory == 'Barchasi') return tourPackages;
    return tourPackages.where((t) => t.category == _selectedCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            snap: true,
            automaticallyImplyLeading: false,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            expandedHeight: 120,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                padding: const EdgeInsets.fromLTRB(16, 50, 16, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Xorijiy Turlar ✈️",
                        style: Theme.of(context).textTheme.headlineLarge),
                    Text("${tourPackages.length} ta mamlakat, ${tourPackages.length} ta tur",
                        style: const TextStyle(fontSize: 13, color: AppColors.textSecondary)),
                  ],
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: SizedBox(
              height: 44,
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                children: _categories.map((cat) {
                  final isSelected = _selectedCategory == cat;
                  return GestureDetector(
                    onTap: () => setState(() => _selectedCategory = cat),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isSelected ? AppColors.primary : AppColors.surfaceVariant,
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Text(cat,
                          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600,
                              color: isSelected ? Colors.white : AppColors.textPrimary)),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 12)),

          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => _TourCard(tour: filtered[i]),
              childCount: filtered.length,
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 100)),
        ],
      ),
    );
  }
}

class _TourCard extends StatelessWidget {
  final TourPackage tour;
  const _TourCard({required this.tour});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.push(context,
          MaterialPageRoute(builder: (_) => TourDetailScreen(tour: tour))),
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        decoration: BoxDecoration(
          color: Theme.of(context).cardTheme.color,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06),
              blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                  child: Image.network(
                    tour.image, height: 200, width: double.infinity, fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 200, color: AppColors.surfaceVariant,
                      child: const Icon(Icons.landscape_rounded, size: 48, color: AppColors.textHint),
                    ),
                  ),
                ),
                // Country badge
                Positioned(
                  top: 12, left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.65),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      Text(tour.flag, style: const TextStyle(fontSize: 16)),
                      const SizedBox(width: 6),
                      Text(tour.country,
                          style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
                    ]),
                  ),
                ),
                // Days badge
                Positioned(
                  top: 12, right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text("${tour.days} kun",
                        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700)),
                  ),
                ),
                // Category
                Positioned(
                  bottom: 12, left: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: AppColors.secondary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(tour.category,
                        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    const Icon(Icons.location_on_rounded, size: 14, color: AppColors.primary),
                    const SizedBox(width: 4),
                    Expanded(child: Text(tour.location,
                        style: const TextStyle(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w600),
                        overflow: TextOverflow.ellipsis)),
                  ]),
                  const SizedBox(height: 6),
                  Text(tour.title,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(tour.description,
                      style: const TextStyle(fontSize: 13, color: AppColors.textSecondary),
                      maxLines: 2, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 6, runSpacing: 6,
                    children: tour.includes.map((inc) => Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(inc, style: const TextStyle(fontSize: 11, color: AppColors.primary, fontWeight: FontWeight.w600)),
                    )).toList(),
                  ),
                  const SizedBox(height: 12),
                  Row(children: [
                    const Icon(Icons.star_rounded, size: 16, color: AppColors.starColor),
                    const SizedBox(width: 4),
                    Text(tour.rating.toStringAsFixed(1),
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                    Text(" (${tour.reviewCount})",
                        style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
                    const Spacer(),
                    Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
                      const Text("boshlab", style: TextStyle(fontSize: 11, color: AppColors.textSecondary)),
                      Text("\$${tour.price.toInt()}",
                          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: AppColors.primary)),
                    ]),
                  ]),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.push(context,
                          MaterialPageRoute(builder: (_) => TourDetailScreen(tour: tour))),
                      child: const Text("Batafsil ko'rish"),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip(this.icon, this.label);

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
