import 'package:get/get.dart';
import 'package:financial_wellbeing/features/product/controllers/product_controller.dart';
import 'package:intl/intl.dart';

class HistoryScreenController extends GetxController {
  final ProductController productController = ProductController.instance;

  // Observable list for filtered product data
  final historyProducts = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchHistoryProducts();
  }

  void fetchHistoryProducts() {
    // Map products from ProductController to a simplified list
    historyProducts.value = productController.products.map((product) {
      return {
        'id': product.id,
        'name': product.name,
        'createdAt': product.createdAt != null
            ? DateFormat('dd MMM yyyy').format(product.createdAt!)
            : 'N/A', // Format date or show 'N/A' if null
      };
    }).toList();
    print(historyProducts);
  }
}
