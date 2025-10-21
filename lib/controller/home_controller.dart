import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../model/product_model.dart';

class HomeController extends GetxController {
  FirebaseFirestore firestore = FirebaseFirestore.instance;
  late CollectionReference productCollection;

  // Text controllers
  TextEditingController productNameController = TextEditingController();
  TextEditingController authorController = TextEditingController();
  TextEditingController productPriceController = TextEditingController();
  TextEditingController imageUrlController = TextEditingController();

  // DropDown & Switch values
  String? genre;
  String? language;
  bool stock = true;
  bool isRecommended = false;
  bool isBestseller = false;
  bool isDiscounted = false;

  RxList<Product> products = <Product>[].obs;

  @override
  Future<void> onInit() async {
    productCollection = firestore.collection('products');
    await fetchProducts();
    super.onInit();
  }

  /// Fetch all products from Firestore
  Future<void> fetchProducts() async {
    try {
      QuerySnapshot snapshot = await productCollection.get();
      List<Product> list = snapshot.docs
          .map((doc) => Product.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
      products.assignAll(list);
    } catch (e) {
      Get.snackbar('Error', 'Fetch product error: $e',
          colorText: Colors.red);
    }
  }

  /// Add a new product
  void addProduct() {
    if (productNameController.text.isEmpty ||
        authorController.text.isEmpty ||
        productPriceController.text.isEmpty ||
        imageUrlController.text.isEmpty ||
        genre == null ||
        language == null) {
      Get.snackbar('Error', 'Please fill all fields', colorText: Colors.red);
      return;
    }

    try {
      final doc = productCollection.doc();
      Product product = Product(
        id: doc.id,
        name: productNameController.text,
        author: authorController.text,
        genre: genre,
        language: language,
        image: imageUrlController.text,
        price: int.tryParse(productPriceController.text),
        stock: stock,
        isRecommended: isRecommended,
        isBestseller: isBestseller,
        isDiscounted: isDiscounted,
      );

      doc.set(product.toJson());
      Get.snackbar('Success', 'Book added successfully',
          colorText: Colors.green);

      clearFields();
      fetchProducts(); // Refresh list
    } catch (e) {
      Get.snackbar('Error', 'Failed to add product: $e', colorText: Colors.red);
    }
  }

  /// Delete a product
  Future<void> deleteProduct(String id) async {
    try {
      await productCollection.doc(id).delete();
      fetchProducts();
      Get.snackbar('Deleted', 'Book deleted successfully',
          colorText: Colors.orange);
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete: $e', colorText: Colors.red);
    }
  }

  /// Reset all input fields
  void clearFields() {
    productNameController.clear();
    authorController.clear();
    productPriceController.clear();
    imageUrlController.clear();
    genre = null;
    language = null;
    stock = true;
    isRecommended = false;
    isBestseller = false;
    isDiscounted = false;
    update();
  }

  @override
  void onClose() {
    productNameController.dispose();
    authorController.dispose();
    productPriceController.dispose();
    imageUrlController.dispose();
    super.onClose();
  }
}
