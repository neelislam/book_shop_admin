import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/home_controller.dart';
import '../widgets/drop_down_button.dart';

class AddProductPage extends StatelessWidget {
  const AddProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (logic) {
      return Scaffold(
        appBar: AppBar(title: const Text('Add Product')),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Center(
                child: Text(
                  'Add New Book',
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
                decoration: const InputDecoration(
                  labelText: 'Book Name',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),

              TextField(
                controller: logic.authorController,
                decoration: const InputDecoration(
                  labelText: 'Author',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),

              TextField(
                controller: logic.productPriceController,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Price',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 10),

              TextField(
                controller: logic.imageUrlController,
                decoration: const InputDecoration(
                  labelText: 'Image URL',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),

              Row(
                children: [
                  Expanded(
                    child: DropDownButton(
                      items: const ['All',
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
                        'Self-Help'],
                      selectedItemText: logic.genre ?? 'Select Genre',
                      onSelected: (val) {
                        logic.genre = val;
                        logic.update();
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DropDownButton(
                      items: const ['English', 'Spanish', 'Bengali', 'Hindi'],
                      selectedItemText: logic.language ?? 'Select Language',
                      onSelected: (val) {
                        logic.language = val;
                        logic.update();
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
                  logic.stock = val == 'true';
                  logic.update();
                },
              ),

              const Divider(height: 30),

              SwitchListTile(
                title: const Text('Recommended'),
                value: logic.isRecommended,
                onChanged: (val) {
                  logic.isRecommended = val;
                  logic.update();
                },
              ),
              SwitchListTile(
                title: const Text('Bestseller'),
                value: logic.isBestseller,
                onChanged: (val) {
                  logic.isBestseller = val;
                  logic.update();
                },
              ),
              SwitchListTile(
                title: const Text('Discounted'),
                value: logic.isDiscounted,
                onChanged: (val) {
                  logic.isDiscounted = val;
                  logic.update();
                },
              ),

              const SizedBox(height: 20),

              Center(
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save),
                  label: const Text('Add Book'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  ),
                  onPressed: logic.addProduct,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
