class AppConstants {
  AppConstants._();

  // API
  static const String baseUrl = 'https://dummyjson.com';
  static const String productsEndpoint = '/products';
  static const String categoriesEndpoint = '/products/categories';
  static const int connectTimeout = 15000;
  static const int receiveTimeout = 15000;
  static const int productsPerPage = 12;

  // Hive boxes
  static const String favoritesBox = 'favorites_box';
  static const String settingsBox = 'settings_box';
  static const String cacheBox = 'cache_box';

  // Settings keys
  static const String langKey = 'selected_language';
  static const String themeKey = 'theme_mode';

  // Categories (mapped from API)
  static const List<String> travelCategories = [
    'All',
    'beauty',
    'fragrances',
    'furniture',
    'groceries',
    'home-decoration',
    'kitchen-accessories',
    'laptops',
    'mens-shirts',
    'mens-shoes',
    'mens-watches',
    'mobile-accessories',
    'motorcycle',
    'skin-care',
    'smartphones',
    'sports-accessories',
    'sunglasses',
    'tablets',
    'tops',
    'vehicle',
    'womens-bags',
    'womens-dresses',
    'womens-jewellery',
    'womens-shoes',
    'womens-watches',
  ];

  // Category icons mapping
  static const Map<String, String> categoryIcons = {
    'All': '🌍',
    'beauty': '💄',
    'fragrances': '🌸',
    'furniture': '🛋️',
    'groceries': '🛒',
    'home-decoration': '🏠',
    'sports-accessories': '⚽',
    'smartphones': '📱',
    'laptops': '💻',
    'vehicle': '🚗',
    'motorcycle': '🏍️',
    'sunglasses': '🕶️',
  };
}

