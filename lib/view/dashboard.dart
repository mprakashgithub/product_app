import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mob_app_test/controller/product_controller.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  ProductController controller = Get.find<ProductController>();

  @override
  void initState() {
    super.initState();
    getDataFromApi(); // Fetch products when the widget is initialized
  }

  getDataFromApi() {
    controller.fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.products.isEmpty) {
        return Scaffold(
          appBar: AppBar(title: const Text('Dashboard')),
          body: Center(child: CircularProgressIndicator()),
        );
      }

      return Scaffold(
        appBar: AppBar(title: const Text('Dashboard')),
        body: ListView.builder(
          itemCount: controller.products.length, // Use the actual item count
          itemBuilder: (context, index) {
            return controller.products.isEmpty
                ? Container(
                    height: 50,
                    width: 50,
                    color: Colors.amber,
                    child: CircularProgressIndicator(),
                  )
                : ListTile(
                    title: Text(
                      controller.products[index].title ?? "",
                    ), // Replace with your actual data
                    leading: Image.network(
                      controller.products[index].thumbnail ?? '',
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  );
          },
        ),
      );
    });
  }
}
