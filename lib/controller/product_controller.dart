import 'package:get/get.dart';
import 'package:mob_app_test/model/product_model.dart';
import 'package:mob_app_test/repository/product_repository.dart';

class ProductController extends GetxController {
  // ProductModel pModel = ProductModel();
  RxList<Product> products = <Product>[].obs;

  Future<void> fetchProducts() async {
    final pModel = await ProductRepository.getProducts();
    products.assignAll(pModel.products ?? []);
  }
}
