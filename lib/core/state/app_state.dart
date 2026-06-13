
class AppState {
  static final AppState _i = AppState._();
  factory AppState() => _i;
  AppState._();

  // User
  String? name;
  String? email;
  String? phone;
  bool isLoggedIn = false;

  // Cards
  List<PaymentCard> cards = [];

  // Cart
  List<CartItem> cartItems = [];

  // Orders
  List<Order> orders = [];

  void login(String e, String n) { email = e; name = n; isLoggedIn = true; }
  void logout() { isLoggedIn = false; name = null; email = null; }

  // Cards
  void addCard(PaymentCard c) => cards.add(c);

  void deposit(String cardId, double amount) {
    final i = cards.indexWhere((c) => c.id == cardId);
    if (i != -1) cards[i] = cards[i].copyWith(balance: cards[i].balance + amount);
  }

  bool pay(double amount) {
    final i = cards.indexWhere((c) => c.balance >= amount);
    if (i == -1) return false;
    cards[i] = cards[i].copyWith(balance: cards[i].balance - amount);
    return true;
  }

  double get totalBalance => cards.fold(0, (s, c) => s + c.balance);

  // Cart
  void addToCart(CartItem item) {
    final i = cartItems.indexWhere((c) => c.id == item.id);
    if (i != -1) {
      cartItems[i] = cartItems[i].copyWith(qty: cartItems[i].qty + 1);
    } else {
      cartItems.add(item);
    }
  }

  void removeFromCart(String id) => cartItems.removeWhere((c) => c.id == id);
  void clearCart() => cartItems.clear();

  void changeQty(String id, int delta) {
    final i = cartItems.indexWhere((c) => c.id == id);
    if (i == -1) return;
    final newQty = cartItems[i].qty + delta;
    if (newQty <= 0) {
      cartItems.removeAt(i);
    } else {
      cartItems[i] = cartItems[i].copyWith(qty: newQty);
    }
  }

  double get cartTotal => cartItems.fold(0, (s, i) => s + i.price * i.qty);
  int get cartCount => cartItems.fold(0, (s, i) => s + i.qty);

  void addOrder(Order o) => orders.insert(0, o);
}

class PaymentCard {
  final String id;
  final String number;
  final String holder;
  final String expiry;
  final String type;
  final int colorValue;
  final double balance;

  PaymentCard({
    required this.id, required this.number, required this.holder,
    required this.expiry, required this.type, required this.colorValue,
    this.balance = 0,
  });

  String get maskedNumber {
    final clean = number.replaceAll(' ', '');
    if (clean.length < 4) return '**** **** **** ****';
    return '**** **** **** ${clean.substring(clean.length - 4)}';
  }

  PaymentCard copyWith({double? balance}) => PaymentCard(
    id: id, number: number, holder: holder, expiry: expiry,
    type: type, colorValue: colorValue, balance: balance ?? this.balance,
  );
}

class CartItem {
  final String id;
  final String title;
  final double price;
  final String image;
  final String category;
  final int qty;

  CartItem({
    required this.id, required this.title, required this.price,
    required this.image, required this.category, this.qty = 1,
  });

  CartItem copyWith({int? qty}) => CartItem(
    id: id, title: title, price: price,
    image: image, category: category, qty: qty ?? this.qty,
  );
}

class Order {
  final String id;
  final String title;
  final double amount;
  final DateTime date;
  final String status;
  final String type;

  Order({
    required this.id, required this.title, required this.amount,
    required this.date, required this.status, required this.type,
  });
}
