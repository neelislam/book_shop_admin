import 'package:books_smart_app_admin/pages/pending_books_page.dart';
import 'package:books_smart_app_admin/pages/track_order_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/home_controller.dart';
import 'add_product_page.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Orders')),
      body: const Center(child: Text('Orders List goes here')),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (logic) {
      return Scaffold(
        appBar: AppBar(
          title: const Text('Bookshop Admin'),
        ),
        body: ListView.builder(
          itemCount: logic.products.length,
          itemBuilder: (context, index) {
            final product = logic.products[index];
            return Card(
              margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              elevation: 3,
              child: ListTile(
                leading: product.image != null && product.image!.isNotEmpty
                    ? ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.network(
                    product.image!,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(Icons.broken_image, size: 60);
                    },
                  ),
                )
                    : const Icon(Icons.book, size: 60),
                title: Text(
                  product.name ?? 'No Name',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Author: ${product.author ?? 'N/A'}'),
                    Text('Genre: ${product.genre ?? 'N/A'}'),
                    Text('Language: ${product.language ?? 'N/A'}'),
                    Text('Price: \$${(product.price ?? 0).toStringAsFixed(2)}'),
                    Text('In Stock: ${product.stock == true ? 'Yes' : 'No'}'),
                  ],
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () {
                    if (product.id != null) {
                      logic.deleteProduct(product.id!);
                    } else {
                      Get.snackbar('Error', 'Product ID is missing', colorText: Colors.red);
                    }
                  },
                ),
              ),
            );
          },
        ),

        // --- Added BottomAppBar for the new button ---
          bottomNavigationBar: BottomAppBar(
            color: Theme.of(context).primaryColor,
            shape: const CircularNotchedRectangle(),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                TextButton.icon(
                  icon: const Icon(Icons.receipt, color: Colors.white),
                  label: const Text('Show Orders', style: TextStyle(color: Colors.white)),
                  onPressed: () => Get.to(() => const TrackOrderPage()),
                ),
                TextButton.icon(
                  icon: const Icon(Icons.pending, color: Colors.white),
                  label: const Text('Pending Posts', style: TextStyle(color: Colors.white)),
                  onPressed: () => Get.to(() => const PendingBooksPage()),
                ),
              ],
            ),
          ),
        // Retained FloatingActionButton for adding products
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            logic.clearFields(); // Clear fields before adding a new product
            Get.to(() => const AddProductPage());
          },
          child: const Icon(Icons.add),
        ),
        // Position the FAB above the BottomAppBar
        floatingActionButtonLocation: FloatingActionButtonLocation.endDocked,
      );
    });
  }
}