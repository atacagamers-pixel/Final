import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const _strings = {
    'uz': {
      'app_name': 'UzTravel',
      'home': 'Bosh sahifa',
      'search': 'Qidiruv',
      'favorites': 'Sevimlilar',
      'profile': 'Profil',
      'explore': 'Kashf eting',
      'popular': 'Mashhur joylar',
      'recommended': 'Tavsiya etilgan',
      'see_all': 'Barchasini ko\'rish',
      'search_hint': 'Joy, shahar, kategoriya...',
      'no_results': 'Natija topilmadi',
      'no_favorites': 'Sevimlilar yo\'q',
      'no_favorites_desc': 'Yoqqan joylarni saqlab boring!',
      'rating': 'Reyting',
      'reviews': 'sharh',
      'price': 'Narx',
      'category': 'Kategoriya',
      'brand': 'Brend',
      'stock': 'Omborda',
      'in_stock': 'Mavjud',
      'out_of_stock': 'Mavjud emas',
      'description': 'Tavsif',
      'share': 'Ulashish',
      'add_to_fav': 'Saqlash',
      'remove_from_fav': 'O\'chirish',
      'all': 'Barchasi',
      'filter': 'Filtr',
      'sort': 'Tartiblash',
      'retry': 'Qayta urinish',
      'error_title': 'Xato yuz berdi',
      'no_internet': 'Internet yo\'q',
      'loading': 'Yuklanmoqda...',
      'language': 'Til',
      'settings': 'Sozlamalar',
      'dark_mode': 'Tungi rejim',
      'min_price': 'Min narx',
      'max_price': 'Max narx',
      'min_rating': 'Min reyting',
      'apply': 'Qo\'llash',
      'clear': 'Tozalash',
      'sort_by_rating': 'Reyting bo\'yicha',
      'sort_by_price_asc': 'Narx: kamdan ko\'pga',
      'sort_by_price_desc': 'Narx: ko\'pdan kamga',
      'sort_by_name': 'Nomi bo\'yicha',
      'added_to_fav': 'Sevimlilarga qo\'shildi',
      'removed_from_fav': 'Sevimlilardan o\'chirildi',
      'discount': 'Chegirma',
      'tap_to_explore': 'Kashf etish uchun bosing',
    },
    'ru': {
      'app_name': 'UzTravel',
      'home': 'Главная',
      'search': 'Поиск',
      'favorites': 'Избранное',
      'profile': 'Профиль',
      'explore': 'Исследуйте',
      'popular': 'Популярные места',
      'recommended': 'Рекомендуем',
      'see_all': 'Смотреть всё',
      'search_hint': 'Место, город, категория...',
      'no_results': 'Ничего не найдено',
      'no_favorites': 'Нет избранного',
      'no_favorites_desc': 'Сохраняйте понравившиеся места!',
      'rating': 'Рейтинг',
      'reviews': 'отзывов',
      'price': 'Цена',
      'category': 'Категория',
      'brand': 'Бренд',
      'stock': 'На складе',
      'in_stock': 'В наличии',
      'out_of_stock': 'Нет в наличии',
      'description': 'Описание',
      'share': 'Поделиться',
      'add_to_fav': 'Сохранить',
      'remove_from_fav': 'Удалить',
      'all': 'Все',
      'filter': 'Фильтр',
      'sort': 'Сортировка',
      'retry': 'Повторить',
      'error_title': 'Произошла ошибка',
      'no_internet': 'Нет интернета',
      'loading': 'Загрузка...',
      'language': 'Язык',
      'settings': 'Настройки',
      'dark_mode': 'Тёмный режим',
      'min_price': 'Мин цена',
      'max_price': 'Макс цена',
      'min_rating': 'Мин рейтинг',
      'apply': 'Применить',
      'clear': 'Очистить',
      'sort_by_rating': 'По рейтингу',
      'sort_by_price_asc': 'Цена: по возрастанию',
      'sort_by_price_desc': 'Цена: по убыванию',
      'sort_by_name': 'По названию',
      'added_to_fav': 'Добавлено в избранное',
      'removed_from_fav': 'Удалено из избранного',
      'discount': 'Скидка',
      'tap_to_explore': 'Нажмите для изучения',
    },
  };

  String translate(String key) {
    final lang = locale.languageCode == 'ru' ? 'ru' : 'uz';
    return _strings[lang]?[key] ?? key;
  }

  String get appName => translate('app_name');
  String get home => translate('home');
  String get search => translate('search');
  String get favorites => translate('favorites');
  String get profile => translate('profile');
  String get explore => translate('explore');
  String get popular => translate('popular');
  String get recommended => translate('recommended');
  String get seeAll => translate('see_all');
  String get searchHint => translate('search_hint');
  String get noResults => translate('no_results');
  String get noFavorites => translate('no_favorites');
  String get noFavoritesDesc => translate('no_favorites_desc');
  String get rating => translate('rating');
  String get reviews => translate('reviews');
  String get price => translate('price');
  String get category => translate('category');
  String get brand => translate('brand');
  String get stock => translate('stock');
  String get inStock => translate('in_stock');
  String get outOfStock => translate('out_of_stock');
  String get description => translate('description');
  String get share => translate('share');
  String get addToFav => translate('add_to_fav');
  String get removeFromFav => translate('remove_from_fav');
  String get all => translate('all');
  String get filter => translate('filter');
  String get sort => translate('sort');
  String get retry => translate('retry');
  String get errorTitle => translate('error_title');
  String get noInternet => translate('no_internet');
  String get loading => translate('loading');
  String get language => translate('language');
  String get settings => translate('settings');
  String get darkMode => translate('dark_mode');
  String get minPrice => translate('min_price');
  String get maxPrice => translate('max_price');
  String get minRating => translate('min_rating');
  String get apply => translate('apply');
  String get clear => translate('clear');
  String get sortByRating => translate('sort_by_rating');
  String get sortByPriceAsc => translate('sort_by_price_asc');
  String get sortByPriceDesc => translate('sort_by_price_desc');
  String get sortByName => translate('sort_by_name');
  String get addedToFav => translate('added_to_fav');
  String get removedFromFav => translate('removed_from_fav');
  String get discount => translate('discount');
  String get tapToExplore => translate('tap_to_explore');
}

class AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['uz', 'ru'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async =>
      AppLocalizations(locale);

  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}

