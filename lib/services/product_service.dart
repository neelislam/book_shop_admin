import 'package:cloud_firestore/cloud_firestore.dart';
import '../model/product_model.dart';

class ProductService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  final CollectionReference productCollection =
  FirebaseFirestore.instance.collection('products');

  Future<void> addProduct(Product product) async {
    await productCollection.doc(product.id).set(product.toJson());
  }

  Future<void> updateProduct(Product product) async {
    if (product.id == null) {
      throw Exception('Product ID is null');
    }
    await productCollection.doc(product.id).update(product.toJson());
  }

  Future<void> deleteProduct(String id) async {
    await productCollection.doc(id).delete();
  }

  Stream<List<Product>> getProductsStream() {
    return productCollection.snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Product.fromJson(doc.data() as Map<String, dynamic>))
          .toList();
    });
  }
}
