import 'package:get/get.dart';

class PaymentController extends GetxController {

  // ── Order data from ItemDetailController ──────────────
  late String itemName;
  late double orderPrice;

  // ── Calculated values ─────────────────────────────────
  late double tax;
  late double deliveryFee;
  late double total;

  // ── Delivery time ─────────────────────────────────────
  final String estimatedTime = '15-30 mins';

  // ── Payment methods ───────────────────────────────────
  final List<Map<String, dynamic>> paymentMethods = [
    {'label': 'Cash On Delivery', 'icon': 'cash',   'id': 'cod'},
    {'label': 'Debit Card',       'icon': 'visa',   'id': 'debit'},
    {'label': 'Credit Card',      'icon': 'master', 'id': 'credit'},
  ];

  // ── Selected payment method (default: COD) ────────────
  final RxString selectedMethod = 'cod'.obs;

  @override
  void onInit() {
    super.onInit();

    // ── Read arguments from ItemDetailController ──────
    final args = Get.arguments as Map<String, dynamic>;

    itemName   = args['name']  ?? '';
    orderPrice = (args['total'] ?? 0.0) as double;

    // ── Calculate tax + delivery ──────────────────────
    tax         = double.parse((orderPrice * 0.03).toStringAsFixed(2));
    deliveryFee = 1.5;
    total       = double.parse(
                    (orderPrice + tax + deliveryFee).toStringAsFixed(2));
  }

  // ── Select payment method ─────────────────────────────
  void selectMethod(String id) {
    selectedMethod.value = id;
  }

  // ── Pay Now → go to Confirmation ─────────────────────
  void onPayNow() {
    Get.toNamed('/confirmation');
  }
}