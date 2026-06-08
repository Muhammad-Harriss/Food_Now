import 'package:get/get.dart';
import 'home_controller.dart';

class FavouritesController extends GetxController {

  // ── Get HomeController instance ───────────────────────
  final HomeController _homeController = Get.find<HomeController>();

  // ── Favourite items from HomeController ───────────────
  List<Map<String, dynamic>> get favouriteItems =>
      _homeController.favouriteItems;

  // ── Favourite indexes ─────────────────────────────────
  RxList<int> get favouriteIndexes =>
      _homeController.favouriteIndexes;

  // ── Remove from favourites ────────────────────────────
  void removeFromFavourites(int foodIndex) {
    _homeController.toggleFavourite(foodIndex);
  }

  // ── Check if favourite ────────────────────────────────
  bool isFavourite(int index) =>
      _homeController.isFavourite(index);

  // ── Navigate to item detail ───────────────────────────
  void onFoodCardTap(int foodIndex) {
    _homeController.onFoodCardTap(foodIndex);
  }
}