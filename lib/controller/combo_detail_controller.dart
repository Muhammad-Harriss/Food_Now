import 'package:get/get.dart';
import '../routes/app_routes.dart';

class ComboDetailController extends GetxController {

  // ── Food item passed from Home ────────────────────────
  late Map<String, dynamic> foodItem;

  // ── Spicy level ───────────────────────────────────────
  final RxDouble spicyLevel = 0.3.obs;

  // ── Size ──────────────────────────────────────────────
  final RxString selectedSize = 'S'.obs;

  // ── Pizza flavors ─────────────────────────────────────
  final List<String> pizzaFlavors = [
    'Pepperoni Supreme',
    'Cheesy Perfection',
    'Veggie Overload',
  ];

  // ── Drinks ────────────────────────────────────────────
  final List<String> drinks = [
    '7UP',
    'Mirinda',
    'Pepsi',
  ];

  // ── Selected flavor & drink ───────────────────────────
  final RxString selectedFlavor = 'Veggie Overload'.obs;
  final RxString selectedDrink  = 'Mirinda'.obs;

  // ── Combo price (fixed) ───────────────────────────────
  final double price = 20.13;

  @override
  void onInit() {
    super.onInit();
    foodItem = Get.arguments as Map<String, dynamic>;
  }

  // ── Select flavor ─────────────────────────────────────
  void selectFlavor(String flavor) {
    selectedFlavor.value = flavor;
  }

  // ── Select drink ──────────────────────────────────────
  void selectDrink(String drink) {
    selectedDrink.value = drink;
  }

  // ── Size controls ─────────────────────────────────────
  void incrementSize() {
    const sizes = ['S', 'M', 'L', 'XL'];
    final index = sizes.indexOf(selectedSize.value);
    if (index < sizes.length - 1) {
      selectedSize.value = sizes[index + 1];
    }
  }

  void decrementSize() {
    const sizes = ['S', 'M', 'L', 'XL'];
    final index = sizes.indexOf(selectedSize.value);
    if (index > 0) {
      selectedSize.value = sizes[index - 1];
    }
  }

  // ── Order Now → go to Payment ─────────────────────────
  void onOrderNow() {
    Get.toNamed(
      AppRoutes.payment,
      arguments: {
        'name'    : 'The Combo Craze',
        'flavor'  : selectedFlavor.value,
        'drink'   : selectedDrink.value,
        'size'    : selectedSize.value,
        'price'   : price,
        'quantity': 1,
        'total'   : price,
      },
    );
  }

  // ── Reset ─────────────────────────────────────────────
  @override
  void onClose() {
    spicyLevel.value    = 0.3;
    selectedSize.value  = 'S';
    selectedFlavor.value = 'Veggie Overload';
    selectedDrink.value  = 'Mirinda';
    super.onClose();
  }
}