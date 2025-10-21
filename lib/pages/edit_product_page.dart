import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/home_controller.dart';
import '../model/product_model.dart';
import '../widgets/drop_down_button.dart';

class EditProductPage extends StatefulWidget {
  final Product product;
  const EditProductPage({super.key, required this.product});

  @override
  State<EditProductPage> createState() => _EditProductPageState();
}

class _EditProductPageState extends State<EditProductPage> {
  final logic = Get.find<HomeController>();

  @override
  void initState() {
    super.initState();

    logic.productNameController.text = widget.product.name ?? '';
    logic.authorController.text = widget.product.author ?? '';
    logic.productPriceController.text = (widget.product.price ?? 0).toString();
    logic.imageUrlController.text = widget.product.image ?? '';
    logic.genre = widget.product.genre;
    logic.language = widget.product.language;
    logic.stock = widget.product.stock ?? true;

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit Product')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'Edit Book Details',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),
            ),
            const SizedBox(height: 16),

            TextField(
              controller: logic.productNameController,
              decoration: const InputDecoration(labelText: 'Book Name'),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: logic.authorController,
              decoration: const InputDecoration(labelText: 'Author'),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: logic.productPriceController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Price'),
            ),

            const SizedBox(height: 10),

            TextField(
              controller: logic.imageUrlController,
              decoration: const InputDecoration(labelText: 'Image URL'),
            ),

            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: DropDownButton(
                    items: const [
                      'All',
                      'Fiction',
                      'Non-fiction',
                      'Science',
                      'History',
                      'Romance',
                      'Children',
                      'Literature',
                      'Biography',
                      'Contemporary Fiction',
                      'Fantasy',
                      'Science Fiction',
                      'Comics',
                      'Finance',
                      'Self-Help'
                    ],
                    selectedItemText: logic.genre ?? 'Select Genre',
                    onSelected: (val) {
                      setState(() {
                        logic.genre = val;
                      });
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DropDownButton(
                    items: const ['English', 'Spanish', 'Bengali', 'Hindi'],
                    selectedItemText: logic.language ?? 'Select Language',
                    onSelected: (val) {
                      setState(() {
                        logic.language = val;
                      });
                    },
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            const Text('Stock Availability:'),
            DropDownButton(
              items: const ['true', 'false'],
              selectedItemText: logic.stock.toString(),
              onSelected: (val) {
                setState(() {
                  logic.stock = val == 'true';
                });
              },
            ),

            const SizedBox(height: 16),
            const Divider(),



            const SizedBox(height: 16),
            // Center(
            //   child: ElevatedButton.icon(
            //     style: ElevatedButton.styleFrom(
            //       backgroundColor: Colors.deepPurple,
            //       foregroundColor: Colors.white,
            //     ),
            //     icon: const Icon(Icons.save),
            //     label: const Text('Update Book'),
            //     onPressed: () {
            //       logic.updateProduct(widget.product);
            //     },
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
