import 'package:get/get.dart';

class ItemDetailController extends GetxController {

  // ── Food item passed from HomeController ──────────────
  late Map<String, dynamic> foodItem;

  // ── Spicy level (0.0 Mild → 1.0 Hot) ─────────────────
  final RxDouble spicyLevel  = 0.3.obs;

  // ── Serving quantity ──────────────────────────────────
  final RxInt quantity       = 1.obs;

  // ── Size selector ─────────────────────────────────────
  final RxString selectedSize = 'S'.obs;

  // ── Static item details ───────────────────────────────
  final Map<String, Map<String, dynamic>> _itemDetails = {
    'Classic Stack': {
      'price'      : 6.50,
      'time'       : '30 mins',
      'rating'     : 4.9,
      'description': 'A timeless burger stacked with a juicy, grilled '
                     'beef patty, fresh lettuce, ripe tomatoes, and a '
                     'generous layer of melted cheese. Topped with our '
                     'signature sauce and nestled in a soft, toasted bun. '
                     'Perfectly crafted for those who love the classics. '
                     'Satisfaction in every bite!',
    },
    'Savory Mayo Melt': {
      'price'      : 4.00,
      'time'       : '15 mins',
      'rating'     : 4.5,
      'description': 'A delightful sandwich loaded with tender, shredded '
                     'chicken coated in creamy mayonnaise. Paired with '
                     'crisp lettuce and a hint of black pepper for an '
                     'irresistible flavor. Served in soft, toasted bread '
                     'for a perfect golden crunch. A melt-in-your-mouth '
                     'experience you\'ll crave again!',
    },
    'Pepperoni Supreme': {
      'price'      : 9.67,
      'time'       : '40 mins',
      'rating'     : 5.0,
      'description': 'A pizza lover\'s dream topped with premium pepperoni '
                     'slices, melted mozzarella, and zesty tomato sauce. '
                     'Enhanced with a sprinkle of Italian herbs for that '
                     'authentic flavor. Baked to perfection with a golden, '
                     'crispy crust. A supreme treat for every pepperoni '
                     'enthusiast!',
    },
  };

  @override
  void onInit() {
    super.onInit();
    foodItem = Get.arguments as Map<String, dynamic>;
  }

  // ── Getters ───────────────────────────────────────────
  Map<String, dynamic> get currentItem =>
      _itemDetails[foodItem['name']] ?? {};

  double get price => (currentItem['price'] ?? 0.0) as double;

  double get totalPrice => price * quantity.value;

  String get itemName    => foodItem['name']  ?? '';
  String get itemImage   => foodItem['image'] ?? '';
  double get itemRating  => (currentItem['rating'] ?? 0.0) as double;
  String get itemTime    => currentItem['time'] ?? '';
  String get description => currentItem['description'] ?? '';

  // ── Controls ──────────────────────────────────────────
  void onSpicyChanged(double value) => spicyLevel.value = value;

  void incrementQty() => quantity.value++;

  void decrementQty() {
    if (quantity.value > 1) quantity.value--;
  }

  void incrementSize() {
    const sizes = ['S', 'M', 'L', 'XL'];
    final i = sizes.indexOf(selectedSize.value);
    if (i < sizes.length - 1) selectedSize.value = sizes[i + 1];
  }

  void decrementSize() {
    const sizes = ['S', 'M', 'L', 'XL'];
    final i = sizes.indexOf(selectedSize.value);
    if (i > 0) selectedSize.value = sizes[i - 1];
  }

  // ── Order Now ─────────────────────────────────────────
  void onOrderNow() {
    Get.toNamed(
      '/payment',
      arguments: {
        'name'    : itemName,
        'price'   : price,
        'quantity': quantity.value,
        'size'    : selectedSize.value,
        'total'   : totalPrice,
      },
    );
  }

  @override
  void onClose() {
    spicyLevel.value   = 0.3;
    quantity.value     = 1;
    selectedSize.value = 'S';
    super.onClose();
  }
}